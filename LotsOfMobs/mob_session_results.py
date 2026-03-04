#This class will use dice_roller.py to roll dice. Apply the dice rolled to their attacks and return the values.
from dice_roller import DiceRoller
from database.load_query import load_query
import sqlite3
import random
from dataclasses import dataclass
from typing import Literal, Callable

def _ability_mod(score: int) -> int:
    return (score - 10) // 2

@dataclass
class EncounterRow:
    encounter_mob_id: int          # encounter_mobs.id (instance key)
    mob_id: int                    # mobs.id (template key)
    mob_name: str                  # mobs.name (Goblin, Kobold, etc).
    random_name: str               # encounter_mobs.random_name (Karen, Judy, Justin)
    current_hp: int
    max_hp: int

    armor_class: int
    initiative_bonus: int
    # saves: store as a dict so dropdown maps easily
    saves: dict[str, int]          # {"STR": 2, "DEX": 4, ...}

    initiative_roll: int | None = None
    initiative_total: int | None = None

class MobSessionResults:

    def __init__(self, conn: sqlite3.Connection, cr_limit: float, *, overage: float = 0.25, preload: bool = True):
        if not (0.125 <= overage <= 0.5):
            raise ValueError("overage must be between 0.125 and 0.5")

        self.conn = conn
        self.cr_limit = float(cr_limit)
        self.overage = float(overage)
        self.max_cr = self.cr_limit + self.overage

        self.mobs: list[EncounterRow]
        self._mob_cache: dict[int, dict] = {}
        self.session_id: int = 0
        self.session_name: str = "For a more descriptive session, please rename this encounter."

    @staticmethod
    def _combine_attack_modes(
            mobs_attack_with: Literal["Normal", "Advantage", "Disadvantage"],
            player_attack_with: Literal["Normal", "Advantage", "Disadvantage"],
    ) -> Literal["Normal", "Advantage", "Disadvantage"]:
        """
        Rule:
          - If mobs is Normal -> use player's setting
          - If mobs is Advantage and player is Disadvantage -> Normal
          - (and the reverse: mobs Disadvantage + player Advantage -> Normal)
          - Otherwise, if one side is Normal -> use the other side
          - Otherwise if they match -> that mode
        """
        if mobs_attack_with == "Normal":
            return player_attack_with

        if player_attack_with == "Normal":
            return mobs_attack_with

        if mobs_attack_with == player_attack_with:
            return mobs_attack_with

        # One is Advantage and the other is Disadvantage => cancels out
        return "Normal"

    @staticmethod
    def a_random_name() -> str:
        name_list = ["Olivia", "Donner", "Pedro" , "Geoff" , "Olga" , "Mateo", "Polly", "Diego", "Christmas", "Santa",
            "Oxford", "Xavier", "Jenny", "Karen", "Lucky", "Lisa", "Louise", "Lily", "Lexy", "Lil", "Lilly",
            "Sun Flower", "Rose", "Petunia", "Ugh", "Brugg", "Jed", "Bush", "Frogger", "Bunny", "Onion",
            "Dumas", "John", "Amber", "Alvin", "Justin", "Capone", "Kelly", "Maple", "Lee K", "Bobby", "Judy",
            "Spurt", "Micolash", "Teddie", "Debby", "Damian", "Gertrude", "Rick", "Cosmo", "Wanda", "Jimbo",
            "Shelby", "Peter", "Kelley", "Carol", "Fuego", "Celadon", "Grampton St. Rumpterfrabble",
            "Alix", "Ben", "Grace", "Jane", "Albert", "Georgia", "Penelope", "Bergen","Schlemp","Wylee",
            "Brennegan","Arnold"]
        random_index = random.randint(0, len(name_list) - 1)
        return name_list[random_index]

    def _roll_d20_mode(self, mode: Literal["Normal", "Advantage", "Disadvantage"]) -> tuple[int, str]:
        """
        Returns (chosen_d20, description_for_log).
        """
        a = DiceRoller.roll_d20()
        if mode == "Normal":
            return a, f"natural {a}"

        b = DiceRoller.roll_d20()
        if mode == "Advantage":
            r = max(a, b)
            return r, f"adv [{a},{b}] -> {r}"

        if mode == "Disadvantage":
            r = min(a, b)
            return r, f"dis [{a},{b}] -> {r}"

        raise ValueError("mode must be 'Normal', 'Advantage', or 'Disadvantage'")

    def _create_new_session_mob_list(self) -> None:
        total_cr = 0.0
        mobs_list: list[tuple[str, str, float]] = []

        # Safety valve so a weird DB state can’t infinite-loop
        max_picks = 500

        sql_clear_mobs_list = load_query("delete_encounter_mobs_by_session_id")
        sql_pick_mob = load_query("get_random_mob")
        sql_insert_encounter_mob = load_query("upsert_mob_to_encounter_mobs")

        # Wipe mob encounter list (session_id = 0) before building a new one
        self.conn.execute(sql_clear_mobs_list, {"session_id": 0})

        for _ in range(max_picks):
            remaining = self.max_cr - total_cr
            if remaining <= 0:
                break

            row = self.conn.execute(
                sql_pick_mob,
                {"remaining": remaining},
            ).fetchone()

            if row is None:
                break

            name = str(row[0])
            cr = float(row[1])

            mobs_list.append((name, self.a_random_name(), cr))
            total_cr += cr

            self.conn.execute(
                sql_insert_encounter_mob,
                {"name": name, "random_name": self.a_random_name()},
            )

        self.conn.commit()
        self.mobs = mobs_list

    def save_encounter(self, session_name: str) -> int:
        """
        Promote the current draft encounter (session_id=0) to a new saved session_id (max+1).
        Returns the new session_id.
        """
        session_name = (session_name or "").strip() or "Saved Encounter"

        sql_next_id = load_query("get_next_session_id")
        sql_save = load_query("save_mob_encounter_session")

        try:
            self.conn.execute("BEGIN IMMEDIATE;")

            row = self.conn.execute(sql_next_id).fetchone()
            new_session_id = int(row[0])

            cur = self.conn.execute(
                sql_save,
                {"new_session_id": new_session_id, "session_name": session_name},
            )

            if cur.rowcount == 0:
                # No draft rows to save
                self.conn.rollback()
                raise ValueError("No draft encounter to save (session_id=0 has no rows).")

            self.conn.commit()

            self.session_id = new_session_id
            self.session_name = session_name
            return new_session_id
        except Exception:
            self.conn.rollback()
            raise

    def list_saved_encounters(self) -> list[tuple[int, str, int]]:
        """
        Returns rows: (session_id, session_name, mob_count) for saved encounters (session_id != 0).
        Useful for populating a GUI dropdown.
        """
        sql = load_query("list_saved_encounters")
        rows = self.conn.execute(sql).fetchall()
        return [(int(r[0]), str(r[1]), int(r[2])) for r in rows]

    def load_encounter(self, session_id: int) -> None:
        """
        Load an encounter into this object (replaces self.mobs).
        This does NOT copy it into the draft slot; it just loads for viewing/rolling/etc.
        """
        session_id = int(session_id)
        if session_id < 0:
            raise ValueError("session_id must be >= 0")

        sql = load_query("get_encounter_mobs_by_session_id")
        rows = self.conn.execute(sql, {"session_id": session_id}).fetchall()
        if not rows:
            raise ValueError(f"No encounter found for session_id={session_id}")

        encounter_rows: list[EncounterRow] = []
        for (
                encounter_mob_id,
                mob_id,
                mob_name,
                random_name,
                current_hp,
                max_hp,
                armor_class,
                initiative_bonus,
                str_score,
                dex_score,
                con_score,
                int_score,
                wis_score,
                cha_score,
                session_name,
        ) in rows:
            saves = {
                "STR": _ability_mod(str_score),
                "DEX": _ability_mod(dex_score),
                "CON": _ability_mod(con_score),
                "INT": _ability_mod(int_score),
                "WIS": _ability_mod(wis_score),
                "CHR": _ability_mod(cha_score),
            }

            encounter_rows.append(
                EncounterRow(
                    encounter_mob_id=int(encounter_mob_id),
                    mob_id=int(mob_id),
                    mob_name=str(mob_name),
                    random_name=str(random_name),
                    current_hp=int(current_hp),
                    max_hp=int(max_hp),
                    armor_class=int(armor_class),
                    initiative_bonus=int(initiative_bonus),
                    saves=saves,
                )
            )

        self.mobs = encounter_rows  # now self.mobs is a list[EncounterRow]
        self.session_id = session_id
        self.session_name = str(rows[0][-1])

    def mob_attack_random_session_target(
            self,
            mob_name: str,
            random_name: str,
            *,
            attack_mode: Literal["Normal", "Advantage", "Disadvantage"] = "Normal",
            target_mode_lookup: Callable[[str], Literal["Normal", "Advantage", "Disadvantage"]] | None = None,
    ) -> str:
        """
        Resolve exactly ONE mob making ONE attack against a random valid session target.
        Intended to be called by the GUI when that mob's "Attack" button is pressed.
        """
        sql_target = load_query("get_random_session_player")
        sql_attack = load_query("get_mob_attack")

        dice = getattr(self, "dice", None) or DiceRoller()

        target_row = self.conn.execute(sql_target).fetchone()
        if target_row is None:
            return f"{random_name} the {mob_name} has no valid targets (no active session party, or all excluded)."

        _, target_name, target_ac, _ = target_row
        target_ac = int(target_ac)

        # --- NEW: combine mob + player modes (if GUI provides the per-player mode lookup) ---
        if target_mode_lookup is not None:
            try:
                player_mode = target_mode_lookup(str(target_name))
            except Exception:
                player_mode = "Normal"
            attack_mode = self._combine_attack_modes(attack_mode, player_mode)

        atk_row = self.conn.execute(sql_attack, {"mob_name": mob_name}).fetchone()
        if atk_row is None:
            return f"{random_name} the {mob_name} has no attacks configured."

        (
            attack_name,
            attack_type,
            dice_count,
            die_size,
            damage_type,
            ability_modifier,
            proficiency_bonus,
            to_hit_override,
            range_results,
        ) = atk_row

        d20, d20_desc = self._roll_d20_mode(attack_mode)
        to_hit_total = d20 + int(proficiency_bonus) + int(ability_modifier) + int(to_hit_override)

        # Natural 1: auto miss (even with advantage/disadvantage, we only look at the chosen die)
        if d20 == 1:
            return (
                f"{random_name} the {mob_name} targets {target_name} (AC {target_ac}) and used {attack_name}: "
                f"to-hit {d20} (CRITICAL FAILURE) -> MISS, damage 0"
            )

        # Natural 20: auto hit + crit damage (double dice)
        if d20 == 20:
            crit_dice_count = int(dice_count) * 2
            dmg_rolls = dice.roll_attack_dice(crit_dice_count, int(die_size))
            damage_total = sum(dmg_rolls) + int(ability_modifier)

            return (
                f"{random_name} the {mob_name} targets {target_name} (AC {target_ac}) and used {attack_name}: "
                f"to-hit {to_hit_total} ({d20_desc}, CRITICAL HIT) -> HIT, "
                f"damage {damage_total} ({crit_dice_count}d{die_size}"
                f"{'+' if int(ability_modifier) >= 0 else ''}{int(ability_modifier)} {damage_type})"
            )

        # Normal hit check
        if to_hit_total < target_ac:
            return (
                f"{random_name} the {mob_name} targets {target_name} (AC {target_ac}) and used {attack_name}: "
                f"to-hit {to_hit_total} ({d20_desc}) -> MISS, damage 0"
            )

        # Normal hit damage
        dmg_rolls = dice.roll_attack_dice(int(dice_count), int(die_size))
        damage_total = sum(dmg_rolls) + int(ability_modifier)

        return (
            f"{random_name} the {mob_name} targets {target_name} (AC {target_ac}) and used {attack_name}: "
            f"to-hit {to_hit_total} ({d20_desc}) -> HIT, "
            f"damage {damage_total} ({dice_count}d{die_size}"
            f"{'+' if int(ability_modifier) >= 0 else ''}{int(ability_modifier)} {damage_type})"
        )

    def mob_initiative_roll(self, mob_row: EncounterRow) -> tuple[int, str]:
        """
        Rolls initiative for ONE mob row, stores it on the row, and returns:
          (initiative_total, log_line)
        """
        d20, d20_desc = self._roll_d20_mode("Normal")
        total = int(d20) + int(mob_row.initiative_bonus)

        mob_row.initiative_roll = int(d20)
        mob_row.initiative_total = int(total)

        return total, (
            f"{mob_row.random_name} the {mob_row.mob_name} rolls initiative: "
            f"{d20_desc} + {int(mob_row.initiative_bonus)} -> {total}"
        )

    def mob_rolls_save(self, mob_row: EncounterRow, save_ability: str) -> str:
        save_ability = save_ability.strip().upper()
        if save_ability not in {"STR", "DEX", "CON", "INT", "WIS", "CHR"}:
            raise ValueError("save_ability must be one of STR/DEX/CON/INT/WIS/CHR")

        mod = int(mob_row.saves[save_ability])  # saves already stores modifiers
        d20 = DiceRoller.roll_d20()
        total = d20 + mod

        who = f"{mob_row.random_name} the {mob_row.mob_name}"
        return f"{who} rolls {save_ability} save: d20 {d20} {mod:+d} -> {total}"

    def mob_attack_all_mobs(self, *, attack_mode: Literal["Normal", "Advantage", "Disadvantage"] = "Normal") -> list[str]:
        """
        Optional: If I want to add an "Attack With All Mobs" button.
        """
        results: list[str] = []
        for row in self.mobs:
            results.append(
                self.mob_attack_random_session_target(
                    mob_name = row.mob_name,
                    random_name = row.random_name,
                    attack_mode=attack_mode,
                )
            )
        return results

    def run(self, *, preload: bool = False):

        if preload:
            self.load_encounter(self.session_id)
        else:
            self._create_new_session_mob_list()