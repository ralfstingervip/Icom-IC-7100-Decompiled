; ============================================================================
; Function: sub_FFF1ECF1
; Address:  0xFFF1ECF1 - 0xFFF1ED0B (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF369A1 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A259 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF423D1 (sub_FFF423C3) [Code_Near_Call]
; ============================================================================

sub_FFF1ECF1:
  ; XREF IN: 0xFFF369A1(Code_Near_Call), 0xFFF3A259(Code_Near_Call), 0xFFF423D1(Code_Near_Call)
  FFF1ECF1  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1ECF7  6601              mov.l   #0, r1
  FFF1ECF9  F457              btst    #7, [r5].b
  FFF1ECFB  200F              beq.b   loc_FFF1ED0A  ; XREF OUT: 0xFFF1ED0A:loc_FFF1ED0A
  FFF1ECFD  FB425C060000      mov.l   #byte_65C, r4  ; XREF OUT: 0x0000065C:byte_65C
  FFF1ED03  B3C5              movu.b  0Eh[r4], r5
  FFF1ED05  6115              cmp     #1, r5
  FFF1ED07  13                beq.s   loc_FFF1ED0A  ; XREF OUT: 0xFFF1ED0A:loc_FFF1ED0A
  FFF1ED08  6611              mov.l   #1, r1
loc_FFF1ED0A:
  ; XREF IN: 0xFFF1ECFB(Code_Near_Jump), 0xFFF1ED07(Code_Near_Jump)
  FFF1ED0A  02                rts
