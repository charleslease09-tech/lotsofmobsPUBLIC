import tkinter as tk
from tkinter import messagebox
import tkinter.font as tkfont
from database.load_query import load_query
from database.create_database import open_or_build_database
from mob_session_results import MobSessionResults
class LotsOfMobsGUI:

    def __init__(self) -> None:
        # Ensure DB exists as soon as the GUI opens
        self.db = open_or_build_database()

        # Color definitions
        bg_color = "#222222"
        button_color = "White"
        left_container_color = "#222222"

        # Main window
        self.root = tk.Tk()
        self.root.title("Lots of Mobs GUI")
        self.root.geometry("1920x1080")
        self.root.minsize(960, 540)
        self.root.configure(background=bg_color)

        # Layout: left panel + right content
        self.root.grid_rowconfigure(0, weight=1)
        self.root.grid_columnconfigure(0, weight=0)  # left panel
        self.root.grid_columnconfigure(1, weight=1)  # right content

        # --- state ---
        _mob_session: MobSessionResults | None = None
        self._party_setup_win = None
        self._set_party_btn = None

        # Player grid state
        self._player_headers = ["Name", "HP", "AC", "Mobs Attack With"]
        self._player_entries: list[list[tk.Entry]] = []
        self._exclude_vars: list[tk.BooleanVar] = []
        self._player_attack_mode_vars: list[tk.StringVar] = []
        self._grid_initialized = False

        # --- LEFT PANEL ---
        container = tk.Frame(self.root, bg=left_container_color)
        container.grid(row=0, column=0, sticky="nsw")

        left_panel = tk.Frame(container, bg=left_container_color)
        left_panel.grid(row=0, column=0, sticky="nsw", padx=(0, 12), pady=12)

        tk.Button(
            left_panel,
            bg=button_color,
            fg=bg_color,
            text="Create New Encounter",
            command=self._open_cr_dialog,
        ).grid(row=0, column=0, sticky="ew", pady=(0, 8))

        tk.Button(
            left_panel,
            bg=button_color,
            fg=bg_color,
            text="Quit",
            command=self._on_quit,
        ).grid(row=99, column=0, sticky="ew", pady=(8, 0))

        # --- RIGHT CONTENT ---
        self._right = tk.Frame(self.root, bg=bg_color)
        self._right.grid(row=0, column=1, sticky="nsew", padx=12, pady=12)
        self._right.grid_columnconfigure(0, weight=1)
        self._right.grid_rowconfigure(0, weight=0)  # players (top)
        self._right.grid_rowconfigure(1, weight=1)  # mobs (middle)
        self._right.grid_rowconfigure(2, weight=0)  # battle log label
        self._right.grid_rowconfigure(3, weight=0)  # battle log

        # Players grid frame (TOP)  <-- the ONLY player grid frame
        self._gui_frame = tk.Frame(self._right, bg=bg_color)
        self._gui_frame.grid(row=0, column=0, sticky="ew", pady=(0, 12))

        # Mobs area (MIDDLE, scrollable)
        mobs_outer = tk.Frame(self._right, bg=bg_color)
        mobs_outer.grid(row=1, column=0, sticky="nsew")
        mobs_outer.grid_rowconfigure(0, weight=1)
        mobs_outer.grid_columnconfigure(0, weight=1)

        self._mobs_canvas = tk.Canvas(mobs_outer, bg=bg_color, highlightthickness=0)
        self._mobs_canvas.grid(row=0, column=0, sticky="nsew")
        mobs_vsb = tk.Scrollbar(mobs_outer, orient="vertical", command=self._mobs_canvas.yview)
        mobs_vsb.grid(row=0, column=1, sticky="ns")
        self._mobs_canvas.configure(yscrollcommand=mobs_vsb.set)

        self._mobs_frame = tk.Frame(self._mobs_canvas, bg=bg_color)
        self._mobs_frame_id = self._mobs_canvas.create_window((0, 0), window=self._mobs_frame, anchor="nw")

        def _on_mobs_frame_config(_e=None) -> None:
            self._mobs_canvas.configure(scrollregion=self._mobs_canvas.bbox("all"))

        def _on_mobs_canvas_config(e) -> None:
            self._mobs_canvas.itemconfigure(self._mobs_frame_id, width=e.width)

        self._mobs_frame.bind("<Configure>", _on_mobs_frame_config)
        self._mobs_canvas.bind("<Configure>", _on_mobs_canvas_config)

        # Battle log (BOTTOM)
        tk.Label(self._right, text="Battle Log", bg=bg_color, fg="white", anchor="w").grid(
            row=2, column=0, sticky="ew", pady=(12, 4)
        )
        self._battle_log = tk.Text(self._right, height=8, wrap="word")
        self._battle_log.grid(row=3, column=0, sticky="ew")

        # Ask for player count ONCE after window is shown
        self.root.after(0, self._ask_player_count)

    def _append_battle_log(self, text: str) -> None:
        self._battle_log.insert(tk.END, text.rstrip("\n") + "\n")
        self._battle_log.see(tk.END)

    def _clear_mobs_table(self) -> None:
        for w in list(self._mobs_frame.winfo_children()):
            w.destroy()

    def _render_mobs_table(self) -> None:
        """
        Full mob rows:
          [Make a Saving Throw] [STR/DEX/CON/INT/WIS/CHR] [Attack] [Normal/Adv/Dis] [name/init/AC] [cur_hp / max_hp]
        """
        self._clear_mobs_table()

        msr = self._mob_session
        if msr is None:
            return

        headers = [
            "Save", "Save Ability",
            "Attack", "Attack Mode",
            "Mob (init / AC)",
            "HP",
        ]
        for c, h in enumerate(headers):
            tk.Label(self._mobs_frame, text=h, bg=self._mobs_frame["bg"], fg="white", anchor="w").grid(
                row=0, column=c, padx=6, pady=(0, 6), sticky="w"
            )

        for i, mob_row in enumerate(msr.mobs, start=1):
            save_var = tk.StringVar(value="STR")
            atk_mode_var = tk.StringVar(value="Normal")
            hp_var = tk.StringVar(value=str(int(mob_row.current_hp)))

            info = (
                f"{mob_row.random_name} the {mob_row.mob_name}  "
                f"init: {int(mob_row.initiative_total or 0)}  "
                f"AC: {int(mob_row.armor_class)}"
            )
            tk.Label(self._mobs_frame, text=info, bg=self._mobs_frame["bg"], fg="white", anchor="w").grid(
                row=i, column=4, padx=6, pady=3, sticky="w"
            )

            def on_save(_r=mob_row, _save=save_var) -> None:
                assert self._mob_session is not None
                try:
                    line = self._mob_session.mob_rolls_save(_r, _save.get())
                except Exception as e:
                    line = f"Save failed: {type(e).__name__}: {e}"
                self._append_battle_log(line)

            def _target_mode_lookup(player_name: str) -> str:
                """
                Optional hook for your player dropdown logic.
                If you haven’t added per-player 'Mobs Attack With' dropdowns yet, this safely returns Normal.
                """
                try:
                    # If you later store player names and their mode vars, update this lookup.
                    # For now: safe default.
                    return "Normal"
                except Exception:
                    return "Normal"

            def on_attack(_r=mob_row, _mode=atk_mode_var) -> None:
                assert self._mob_session is not None
                try:
                    line = self._mob_session.mob_attack_random_session_target(
                        mob_name=_r.mob_name,
                        random_name=_r.random_name,
                        attack_mode=_mode.get(),  # type: ignore[arg-type]
                        target_mode_lookup=_target_mode_lookup,  # combines mob+player modes if you implement lookup
                    )
                except Exception as e:
                    line = f"Attack failed: {type(e).__name__}: {e}"
                self._append_battle_log(line)

            def persist_hp(_e=None, _r=mob_row, _v=hp_var) -> None:
                raw = (_v.get() or "").strip()
                try:
                    hp = int(raw)
                except ValueError:
                    messagebox.showerror("Invalid HP", "Current HP must be an integer.")
                    _v.set(str(int(_r.current_hp)))
                    return

                if hp < 0:
                    hp = 0
                if hp > int(_r.max_hp):
                    hp = int(_r.max_hp)

                _r.current_hp = int(hp)
                _v.set(str(int(hp)))

                # persist to DB
                try:
                    self.db.conn.execute(
                        "UPDATE encounter_mobs SET current_hp = ? WHERE id = ?",
                        (int(hp), int(_r.encounter_mob_id)),
                    )
                    self.db.conn.commit()
                except Exception as ex:
                    self.db.conn.rollback()
                    messagebox.showerror("DB error", f"Failed to save HP:\n{type(ex).__name__}: {ex}")

            tk.Button(self._mobs_frame, text="Make a Saving Throw", command=on_save).grid(
                row=i, column=0, padx=6, pady=3, sticky="w"
            )
            tk.OptionMenu(self._mobs_frame, save_var, "STR", "DEX", "CON", "INT", "WIS", "CHR").grid(
                row=i, column=1, padx=6, pady=3, sticky="w"
            )

            tk.Button(self._mobs_frame, text="Attack", command=on_attack).grid(
                row=i, column=2, padx=6, pady=3, sticky="w"
            )
            tk.OptionMenu(self._mobs_frame, atk_mode_var, "Normal", "Advantage", "Disadvantage").grid(
                row=i, column=3, padx=6, pady=3, sticky="w"
            )

            info = f"{mob_row.random_name} the {mob_row.mob_name}  init: {int(mob_row.initiative_total or 0)}"
            tk.Label(self._mobs_frame, text=info, bg=self._mobs_frame["bg"], font=("Arial", 18), fg="white", anchor="w").grid(
                row=i, column=4, padx=6, pady=3, sticky="w"
            )

            hp_frame = tk.Frame(self._mobs_frame, bg=self._mobs_frame["bg"])
            hp_frame.grid(row=i, column=5, padx=6, pady=3, sticky="w")

            hp_entry = tk.Entry(hp_frame, textvariable=hp_var, width=6)
            hp_entry.grid(row=0, column=0, sticky="w")
            hp_entry.bind("<FocusOut>", persist_hp)
            hp_entry.bind("<Return>", persist_hp)

            tk.Label(hp_frame, text=f"/ {int(mob_row.max_hp)}", bg=self._mobs_frame["bg"], fg="white").grid(
                row=0, column=1, padx=(6, 0), sticky="w"
            )

    def _open_cr_dialog(self) -> None:
        """
        Pop-up: asks for CR, then creates a new encounter in the DB (draft session_id=0).
        """
        dlg = tk.Toplevel(self.root)
        dlg.title("Create New Encounter")
        dlg.transient(self.root)
        dlg.grab_set()

        tk.Label(dlg, text="Please Enter Challenge Rating:").grid(
            row=0, column=0, padx=12, pady=(12, 6), sticky="w"
        )

        cr_var = tk.StringVar(value="1")
        cr_entry = tk.Entry(dlg, textvariable=cr_var, width=10)
        cr_entry.grid(row=0, column=1, padx=12, pady=(12, 6), sticky="w")
        cr_entry.focus_set()
        cr_entry.selection_range(0, tk.END)

        def ok() -> None:
            raw = (cr_var.get() or "").strip()
            try:
                cr = float(raw)
            except ValueError:
                messagebox.showerror("Invalid CR", "Please enter a number like 0.25, 1, 2, 5, etc.")
                return

            if cr <= 0:
                messagebox.showerror("Invalid CR", "Challenge Rating must be > 0.")
                return

            dlg.destroy()
            self._create_new_encounter(cr)

        def cancel() -> None:
            dlg.destroy()

        tk.Button(dlg, text="OK", command=ok).grid(row=1, column=0, padx=12, pady=(0, 12), sticky="w")
        tk.Button(dlg, text="Cancel", command=cancel).grid(row=1, column=1, padx=12, pady=(0, 12), sticky="w")

        dlg.bind("<Return>", lambda _e: ok())
        dlg.bind("<Escape>", lambda _e: cancel())

    def _create_new_encounter(self, cr: float) -> None:
        """
        Creates the encounter in DB, THEN loads it and renders mobs + initiative lines to Battle Log.
        """
        try:
            msr = MobSessionResults(self.db.conn, cr)
            msr.run(preload=False)
            msr.load_encounter(0)

            for mob_row in msr.mobs:
                _total, line = msr.mob_initiative_roll(mob_row)
                self._append_battle_log(line)

            msr.mobs.sort(key=lambda m: int(m.initiative_total or -999999), reverse=True)

            # IMPORTANT: store it so _render_mobs_table() has something to render
            self._mob_session = msr
            self._render_mobs_table()

        except Exception as e:
            messagebox.showerror("Encounter failed", f"Failed to create encounter:\n{type(e).__name__}: {e}")

    def _on_quit(self):
        if getattr(self, "db", None) is not None:
            try:
                self.db.conn.close()
            except Exception:
                pass
        self.root.destroy()

    def run(self):
        self.root.mainloop()

    def _open_party_setup_modal(self) -> None:
        win = tk.Toplevel(self.root)
        win.title("Set Party for Session")
        win.transient(self.root)
        win.grab_set()  # makes main window non-interactable
        self._party_setup_win = win

        tk.Label(win, text="How many Players?").grid(row=0, column=0, padx=12, pady=(12, 6), sticky="w")

        count_var = tk.IntVar(value=4)
        spin = tk.Spinbox(win, from_=1, to=12, textvariable=count_var, width=5)
        spin.grid(row=1, column=0, padx=12, pady=(0, 12), sticky="w")

        def on_ok() -> None:
            try:
                count = int(count_var.get())
            except Exception:
                messagebox.showerror("Invalid number", "Please enter a valid player count.")
                return
            if count < 1:
                messagebox.showerror("Invalid number", "Player count must be at least 1.")
                return

            # Build the grid in the main window area (your spreadsheet UI)
            self._build_player_grid(count)

            # Add the session button row (in the main window area)
            self._render_player_buttons()

            # Close the small "How many players" modal
            win.destroy()
            self._party_setup_win = None

        def on_load_players() -> None:
            self._load_players_from_db()
            self._render_player_buttons()
            win.destroy()
            self._party_setup_win = None

        tk.Button(win, text="OK", command=on_ok).grid(row=2, column=0, padx=12, pady=(0, 6), sticky="w")
        tk.Button(win, text="Load Players", command=on_load_players).grid(
            row=3, column=0, padx=12, pady=(0, 12), sticky="w"
        )

        def on_close() -> None:
            # If they close without setting party, you can either quit or allow main window anyway.
            # Here: allow closing, and main becomes interactable.
            win.destroy()
            self._party_setup_win = None

        win.protocol("WM_DELETE_WINDOW", on_close)

    def _start_new_session(self) -> int:
        """
        Marks all previous sessions inactive, creates a new active session, returns its id.
        """
        cur = self.db.conn.cursor()
        cur.execute("UPDATE player_sessions SET is_active = 0 WHERE is_active = 1")
        cur.execute("INSERT INTO player_sessions (is_active) VALUES (1)")
        return int(cur.lastrowid)

    def _save_current_grid_to_session(self, session_id: int) -> None:
        cur = self.db.conn.cursor()
        cur.execute("DELETE FROM session_players WHERE session_id = ?", (session_id,))

        for idx, row_entries in enumerate(self._player_entries):
            name = row_entries[0].get().strip()
            if not name:
                continue

            excluded = 1 if (idx < len(self._exclude_vars) and self._exclude_vars[idx].get()) else 0

            player_id_row = cur.execute(
                "SELECT id FROM player_characters WHERE name = ?",
                (name,),
            ).fetchone()
            if player_id_row is None:
                continue

            player_id = int(player_id_row[0])
            cur.execute(
                "INSERT OR REPLACE INTO session_players (session_id, player_id, excluded) VALUES (?, ?, ?)",
                (session_id, player_id, excluded),
            )

    def _render_player_buttons(self) -> None:
        for w in list(self._gui_frame.winfo_children()):
            if getattr(w, "_lom_controls", False):
                w.destroy()

        controls_row = len(self._player_entries) + 2
        total_cols = len(self._player_headers) + 1  # +1 for the "Exclude" column

        def _mk_button(text: str, command):
            b = tk.Button(self._gui_frame, text=text, command=command)
            b._lom_controls = True
            return b

        # Keep a reference so we can disable/destroy it later
        self._set_party_btn = _mk_button("Set Party for Session", self._on_set_party_for_session)
        self._set_party_btn.grid(row=controls_row, column=0, pady=(12, 0), sticky="w")

        _mk_button("Save Players", self._save_players_to_db).grid(
            row=controls_row, column=1, pady=(12, 0), sticky="w"
        )
        _mk_button("Load Players", self._load_players_from_db).grid(
            row=controls_row, column=2, pady=(12, 0), sticky="w"
        )

        # Optional: add an invisible spacer so buttons don't collide with later columns
        tk.Label(self._gui_frame, text="", bg=self._gui_frame["bg"]).grid(
            row=controls_row, column=3, columnspan=max(1, total_cols - 3), sticky="ew"
        )

    def _on_set_party_for_session(self) -> None:
        """
        Persists the current grid as the active session party, then closes the party setup window (if open).
        After this, the main GUI is interactable.
        """
        rows = []
        for row_entries in self._player_entries:
            values = [e.get().strip() for e in row_entries]
            name = values[0]
            if not name:
                messagebox.showerror("Missing name", "Each player must have a Name.")
                return

            try:
                hp = int(values[1])
                ac = int(values[2])
            except ValueError:
                messagebox.showerror("Invalid input", "HP/AC must be integers.")
                return

            rows.append((name, hp, ac))

        try:
            sql_upsert_players = load_query("upsert_player_characters")
            self.db.conn.executemany(sql_upsert_players, rows)

            session_id = self._start_new_session()
            self._save_current_grid_to_session(session_id)

            self.db.conn.commit()
        except Exception as e:
            self.db.conn.rollback()
            messagebox.showerror("Database error", f"Failed to set party:\n{e}")
            return

        messagebox.showinfo("Party Set", "Party saved for this session. Main GUI is now ready.")

        # Disable (or destroy) the button so it "goes away"
        btn = getattr(self, "_set_party_btn", None)
        if btn is not None and btn.winfo_exists():
            btn.destroy()

    def _save_players_to_db(self) -> None:
        rows = []
        for row_entries in self._player_entries:
            values = [e.get().strip() for e in row_entries]
            name = values[0]
            if not name:
                messagebox.showerror("Missing name", "Each player must have a Name.")
                return

            try:
                hp = int(values[1])
                ac = int(values[2])
            except ValueError:
                messagebox.showerror("Invalid input", "HP/AC/Saves must be integers.")
                return

            rows.append((name, hp, ac))

        try:
            sql_upsert_players = load_query("upsert_player_characters")
            self.db.conn.executemany(sql_upsert_players, rows)

            session_id = self._start_new_session()
            self._save_current_grid_to_session(session_id)

            self.db.conn.commit()
        except Exception as e:
            self.db.conn.rollback()
            messagebox.showerror("Database error", f"Failed to save players/session:\n{e}")
            return

        messagebox.showinfo("Saved", "Players saved and session party set.")

    def _ask_player_count(self) -> None:
        dialog = tk.Toplevel(self.root)
        dialog.title("Players")
        dialog.transient(self.root)
        dialog.grab_set()

        tk.Label(dialog, text="How many Players?").grid(row=0, column=0, padx=12, pady=(12, 6), sticky="w")

        count_var = tk.IntVar(value=4)
        spin = tk.Spinbox(dialog, from_=1, to=12, textvariable=count_var, width=5)
        spin.grid(row=1, column=0, padx=12, pady=(0, 12), sticky="w")

        def on_ok() -> None:
            try:
                count = int(count_var.get())
            except Exception:
                messagebox.showerror("Invalid number", "Please enter a valid player count.")
                return

            if count < 1:
                messagebox.showerror("Invalid number", "Player count must be at least 1.")
                return

            dialog.destroy()
            self._open_player_stats_entry_modal(count)

        def on_load() -> None:
            dialog.destroy()
            self._load_players_from_db()

        tk.Button(dialog, text="OK", command=on_ok).grid(row=2, column=0, padx=12, pady=(0, 6), sticky="w")

        if self._has_saved_players():
            tk.Button(dialog, text="Load Players", command=on_load).grid(
                row=3, column=0, padx=12, pady=(0, 12), sticky="w"
            )
        else:
            tk.Label(dialog, text="No saved players found.").grid(
                row=3, column=0, padx=12, pady=(0, 12), sticky="w"
            )

        dialog.protocol("WM_DELETE_WINDOW", dialog.destroy)

    def _open_player_stats_entry_modal(self, count: int) -> None:
        """
        Second window: user enters player stat information here.
        On OK, we copy it into the main window's player grid.
        """
        win = tk.Toplevel(self.root)
        win.title("Enter Player Stats")
        win.transient(self.root)
        win.grab_set()

        frame = tk.Frame(win)
        frame.grid(row=0, column=0, padx=12, pady=12, sticky="nsew")

        entry_headers = [
            "Name", "HP", "AC",
        ]

        # headers
        for c, h in enumerate(entry_headers):
            tk.Label(frame, text=h, anchor="w").grid(row=0, column=c, padx=6, pady=(0, 6), sticky="w")

        tk.Label(frame, text="Mobs Attack With", anchor="w").grid(
            row=0, column=len(entry_headers), padx=6, pady=(0, 6), sticky="w"
        )

        rows_entries: list[list[tk.Entry]] = []
        rows_modes: list[tk.StringVar] = []

        # rows
        for r in range(count):
            row_i = r + 1

            row_entries: list[tk.Entry] = []
            defaults = [
                f"Player {r+1}", "0", "0"]

            for c, default in enumerate(defaults):
                e = tk.Entry(frame, width=14)
                if c == 0:
                    e.config(width=18)
                e.grid(row=row_i, column=c, padx=6, pady=3, sticky="w")
                e.insert(0, default)
                row_entries.append(e)

            mode_var = tk.StringVar(value="Normal")
            tk.OptionMenu(frame, mode_var, "Normal", "Advantage", "Disadvantage").grid(
                row=row_i, column=len(entry_headers), padx=6, pady=3, sticky="w"
            )

            rows_entries.append(row_entries)
            rows_modes.append(mode_var)

        buttons = tk.Frame(win)
        buttons.grid(row=1, column=0, padx=12, pady=(0, 12), sticky="e")

        def ok() -> None:
            # Validate + build main-grid rows
            collected: list[dict] = []
            for i in range(count):
                values = [e.get().strip() for e in rows_entries[i]]
                name = values[0]
                if not name:
                    messagebox.showerror("Missing name", f"Player {i+1} needs a Name.")
                    return

                try:
                    hp = int(values[1]); ac = int(values[2])
                except ValueError:
                    messagebox.showerror("Invalid input", f"Player {i+1}: HP/AC/Saves must be integers.")
                    return

                collected.append(
                    {
                        "name": name,
                        "hp": hp,
                        "ac": ac,
                        "mobs_attack_with": rows_modes[i].get(),
                    }
                )

            # Write to the main player grid
            self._build_player_grid(0)
            for row in collected:
                self._append_player_row(values=row, excluded=False)
            self._render_player_buttons()

            try:
                win.grab_release()
            except Exception:
                pass
            win.destroy()

        def cancel() -> None:
            try:
                win.grab_release()
            except Exception:
                pass
            win.destroy()

        tk.Button(buttons, text="OK", command=ok).grid(row=0, column=0, padx=(0, 8))
        tk.Button(buttons, text="Cancel", command=cancel).grid(row=0, column=1)

        win.bind("<Return>", lambda _e: ok())
        win.bind("<Escape>", lambda _e: cancel())

        # Also handle window X button:
        win.protocol("WM_DELETE_WINDOW", cancel)

        win.bind("<Return>", lambda _e: ok())
        win.bind("<Escape>", lambda _e: cancel())

    def _build_player_grid(self, count: int) -> None:
    
        for w in self._gui_frame.winfo_children():
            w.destroy()
    
        self._player_entries.clear()
        self._exclude_vars.clear()
        self._player_attack_mode_vars.clear()
        self._grid_initialized = False
    
        self._init_player_grid_headers()
    
        for r in range(count):
            self._append_player_row(
                values={
                    "name": f"Player {r + 1}",
                    "hp": 0,
                    "ac": 0,
                    "mobs_attack_with": "Normal",
                },
                excluded=False,
            )
    
        self._render_player_buttons()

    def _init_player_grid_headers(self) -> None:
        if self._grid_initialized:
            return
    
        # Headers for entry columns (everything except Exclude)
        for c, header in enumerate(self._player_headers):
            lbl = tk.Label(self._gui_frame, text=header, anchor="w")
            lbl.grid(row=0, column=c, padx=6, pady=(0, 6), sticky="w")
    
        exclude_col = len(self._player_headers)
        tk.Label(self._gui_frame, text="Exclude player for session?", anchor="w").grid(
            row=0, column=exclude_col, padx=6, pady=(0, 6), sticky="w"
        )

        self._grid_initialized = True

    def _append_player_row(self, values: dict | None = None, *, excluded: bool = False) -> None:
        """
        Adds one player row under headers:
          Name | HP | AC | Mobs Attack With | Exclude
        """
        self._init_player_grid_headers()

        if values is None:
            values = {
                "name": f"Player {len(self._player_entries) + 1}",
                "hp": 0,
                "ac": 0,
                "mobs_attack_with": "Normal",
            }

        r = len(self._player_entries) + 1  # row 0 is headers

        row_entries: list[tk.Entry] = []

        name_e = tk.Entry(self._gui_frame, width=18)
        name_e.grid(row=r, column=0, padx=6, pady=3, sticky="w")
        name_e.insert(0, str(values.get("name", "")))
        row_entries.append(name_e)

        hp_e = tk.Entry(self._gui_frame, width=10)
        hp_e.grid(row=r, column=1, padx=6, pady=3, sticky="w")
        hp_e.insert(0, str(values.get("hp", 0)))
        row_entries.append(hp_e)

        ac_e = tk.Entry(self._gui_frame, width=10)
        ac_e.grid(row=r, column=2, padx=6, pady=3, sticky="w")
        ac_e.insert(0, str(values.get("ac", 0)))
        row_entries.append(ac_e)

        self._player_entries.append(row_entries)

        mobs_attack_with = tk.StringVar(value=str(values.get("mobs_attack_with") or "Normal"))
        self._player_attack_mode_vars.append(mobs_attack_with)
        tk.OptionMenu(self._gui_frame, mobs_attack_with, "Normal", "Advantage", "Disadvantage").grid(
            row=r, column=3, padx=6, pady=3, sticky="w"
        )

        v = tk.BooleanVar(value=excluded)
        self._exclude_vars.append(v)
        tk.Checkbutton(self._gui_frame, variable=v).grid(
            row=r, column=len(self._player_headers), padx=6, pady=3, sticky="w"
        )

    def _on_add_player(self) -> None:
        self._append_player_row()
        self._render_player_buttons()

    def _player_name_in_grid(self, name: str) -> bool:

        name_norm = (name or "").strip().casefold()
        if not name_norm:
            return False

        for row_entries in self._player_entries:
            if not row_entries:
                continue
            existing = row_entries[0].get().strip().casefold()
            if existing == name_norm:
                return True
        return False

    def _open_load_player_by_name_dialog(self) -> None:
        dialog = tk.Toplevel(self.root)
        dialog.title("Load Player From Name")
        dialog.transient(self.root)
        dialog.grab_set()

        tk.Label(dialog, text="Enter player name:").grid(row=0, column=0, padx=12, pady=(12, 6), sticky="w")
        name_entry = tk.Entry(dialog, width=30)
        name_entry.grid(row=1, column=0, padx=12, pady=(0, 6), sticky="w")
        name_entry.focus_set()

        status_lbl = tk.Label(dialog, text="", fg="red")
        status_lbl.grid(row=2, column=0, padx=12, pady=(0, 6), sticky="w")

        def on_load() -> None:
            name = name_entry.get().strip()
            if not name:
                status_lbl.config(text="Enter a name.")
                return

            if self._player_name_in_grid(name):
                status_lbl.config(text="Player already added.")
                return

            row = self.db.conn.execute(
                "load_player_by_name",
                (name,),
            ).fetchone()

            if row is None:
                status_lbl.config(text="Player Not Found")
                return

            values = {
                "name": row[0],
                "hp": row[1],
                "ac": row[2]
            }
            self._append_player_row(values=values, excluded=False)
            self._render_player_buttons()
            status_lbl.config(text="Loaded.")
            name_entry.delete(0, tk.END)
            name_entry.focus_set()

        def on_close() -> None:
            dialog.destroy()

        tk.Button(dialog, text="Load", command=on_load).grid(row=3, column=0, padx=12, pady=(0, 6), sticky="w")
        tk.Button(dialog, text="Close", command=on_close).grid(row=4, column=0, padx=12, pady=(0, 12), sticky="w")

        dialog.protocol("WM_DELETE_WINDOW", on_close)

    def _has_saved_players(self) -> bool:
        try:
            sql = load_query("check_for_players")
            row = self.db.conn.execute(sql).fetchone()
            return row is not None
        except Exception:
            return False

    def _load_players_from_db(self) -> None:
        try:
            sql = load_query("load_previous_players_session")
            rows = self.db.conn.execute(sql).fetchall()
        except Exception as e:
            messagebox.showerror("Database error", f"Failed to load players:\n{e}")
            return

        if not rows:
            messagebox.showinfo("No players", "No saved players found to load.")
            self._build_player_grid(1)
            return

        self._build_player_grid(0)
        for row in rows:
            if self._player_name_in_grid(row[0]):
                continue
            self._append_player_row(
                values={
                    "name": row[0],
                    "hp": row[1],
                    "ac": row[2],
                    "mobs_attack_with": "Normal",
                },
                excluded=False,
            )
        self._render_player_buttons()