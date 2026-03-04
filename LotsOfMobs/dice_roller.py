#This class will handle dice rolling and return the results in a list.

import random


class DiceRoller:

    def roll_attack_dice(self, dice_count: int, dice_sides: int) -> list:
        return [random.randint(1, dice_sides) for _ in range(dice_count)]

    def roll_d20() -> int:
        return random.randint(1, 20)