; ============================================================================
; Function: sub_FFF470A6
; Address:  0xFFF470A6 - 0xFFF470BC (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF470CF (sub_FFF470BC) [Code_Near_Call]
;   <- 0xFFF47178 (sub_FFF47168) [Code_Near_Call]
; ============================================================================

sub_FFF470A6:
  ; XREF IN: 0xFFF470CF(Code_Near_Call), 0xFFF47178(Code_Near_Call)
  FFF470A6  EF15              mov.l   r1, r5
  FFF470A8  6601              mov.l   #0, r1
  FFF470AA  6674              mov.l   #7, r4
loc_FFF470AC:
  ; XREF IN: 0xFFF470B7(Code_Near_Jump)
  FFF470AC  5B55              movu.b  r5, r5
  FFF470AE  7C05              btst    #0, r5
  FFF470B0  13                beq.s   loc_FFF470B3  ; XREF OUT: 0xFFF470B3:loc_FFF470B3
  FFF470B1  6211              add     #1, r1
loc_FFF470B3:
  ; XREF IN: 0xFFF470B0(Code_Near_Jump)
  FFF470B3  6815              shlr    #1, r5
  FFF470B5  6014              sub     #1, r4
  FFF470B7  21F5              bne.b   loc_FFF470AC  ; XREF OUT: 0xFFF470AC:loc_FFF470AC
  FFF470B9  5B11              movu.b  r1, r1
  FFF470BB  02                rts
