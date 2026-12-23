; ============================================================================
; Function: sub_FFF362DD
; Address:  0xFFF362DD - 0xFFF362FF (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CE0E (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D1B (sub_FFF28C7C) [Code_Near_Call]
; ============================================================================

sub_FFF362DD:
  ; XREF IN: 0xFFF1CE0E(Code_Near_Call), 0xFFF28D1B(Code_Near_Call)
  FFF362DD  FB42CBB10000      mov.l   #byte_B1CB, r4  ; XREF OUT: 0x0000B1CB:byte_B1CB
  FFF362E3  F447              btst    #7, [r4].b
  FFF362E5  2019              beq.b   loc_FFF362FE  ; XREF OUT: 0xFFF362FE:loc_FFF362FE
  FFF362E7  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF362ED  B5B5              movu.b  16h[r3], r5
  FFF362EF  755550            cmp     #50h, r5 ; 'P'
  FFF362F2  230C              bltu.b  loc_FFF362FE  ; XREF OUT: 0xFFF362FE:loc_FFF362FE
  FFF362F4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF362FA  F057              bset    #7, [r5].b
  FFF362FC  F04F              bclr    #7, [r4].b
loc_FFF362FE:
  ; XREF IN: 0xFFF362E5(Code_Near_Jump), 0xFFF362F2(Code_Near_Jump)
  FFF362FE  02                rts
