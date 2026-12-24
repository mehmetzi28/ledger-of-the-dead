# When each system opens

New players meet the game gradually. Most gates are counted in distinct gate clears (`S.ti.clr`), not stored flags.

| When | What opens |
|---|---|
| Start | Rat Warren (E), the Market, Strike / Soul Siphon / Bone Ward, raising (the first raise always succeeds) |
| Level 2+ | Skills, one per level band (Bone Spear at 2 ... Deathless Will at 22) |
| Level 4 / 8 / 12 / 17 / 23 | Gates D / C / B / A / S (Recommended levels 1/5/9/16/19/27, Vane Abbey 31, at the current tuning, `gateRec`) |
| First clear of a gate | Hard difficulty on it (then Brutal, then Nightmare); omens start; cursed days from the second gate on |
| Level 6 (or holding bone dust) | Salvage, enchanting, tempering, Awakening (the workshop, `workOpen`) |
| 2 distinct clears | Town tab: buildings, the Reserve, bounty board, Flesh Pit (fusion) |
| Town + 2 building levels | Siege nights, every 7-10 days |
| 3 distinct clears + level 8 | The Pantheon (faith) |
| 3 distinct clears + level 10 | The Hell Tower |
| 4 distinct clears | The Rival |
| A raised elite or boss with Commander | Raids (the War table) |
| Level 20 | An ultimate (Souls) |
| Level 30 / 50 | First / second capstone of your main skill path |
| Throne of Ash cleared | Weekly Trials, New Game+, cursed gates rise to near your level |
| Throne cleared + level 40 | The Rift |
| Throne cleared + a key (Tower floor 70 and 20 torn pages, or all six secret masters slain) | Vane Abbey (SS), the seventh gate (R3) |

**Pacing, R38 PR A** (`game_pacing.gd`): one table, `UNLOCK`, names every system with its open check, its phase (the
first days, the web, the late kit), its step before (`pre`) and a hint. `S.unlk` keeps the first day each row opened
(recorded at dawn, which says "New:", and on the way home). The Codex's first page after Basics, *The road ahead*, lists
every row: open with its day, closed with its next step, or Later. The late kit comes sooner: the Bone Workshop opens at
Crypt 1 once the crypt has held 2 raids, the first construct's parts take half the trophies, a raised elite adds 1
corruption, the forms open at corruption 40 (stage 2 at 65, the apotheosis at 90) and the abbey's deep key needs Tower
floor 70. The workbench opens on a clear with spare gear or dust in hand, brewing at 4 trophies.
