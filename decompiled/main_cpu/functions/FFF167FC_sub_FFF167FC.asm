; ============================================================================
; Function: sub_FFF167FC
; Address:  0xFFF167FC - 0xFFF16812 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF16860 (sub_FFF16847) [Code_Near_Call]
;   <- 0xFFF241DB (sub_FFF241DB) [Code_Near_Call]
; ============================================================================

sub_FFF167FC:
  ; XREF IN: 0xFFF16860(Code_Near_Call), 0xFFF241DB(Code_Near_Call)
  FFF167FC  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF16802  5945AE            movu.b  0AEh[r4], r5
  FFF16805  6611              mov.l   #1, r1
  FFF16807  6105              cmp     #0, r5
  FFF16809  10                beq.s   loc_FFF16811  ; XREF OUT: 0xFFF16811:loc_FFF16811
  FFF1680A  6015              sub     #1, r5
  FFF1680C  C745AE            mov.b   r5, 0AEh[r4]
  FFF1680F  6601              mov.l   #0, r1
loc_FFF16811:
  ; XREF IN: 0xFFF16809(Code_Near_Jump)
  FFF16811  02                rts
