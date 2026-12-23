; ============================================================================
; Function: sub_FFF03915
; Address:  0xFFF03915 - 0xFFF03932 (size=29 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03EE7 (sub_FFF03EDD) [Code_Near_Call]
;   <- 0xFFF03F5F (sub_FFF03F52) [Code_Near_Call]
; ============================================================================

sub_FFF03915:
  ; XREF IN: 0xFFF03EE7(Code_Near_Call), 0xFFF03F5F(Code_Near_Call)
  FFF03915  6603              mov.l   #0, r3
  FFF03917  FB4248D2F7FF      mov.l   #unk_FFF7D248, r4  ; XREF OUT: 0xFFF7D248:unk_FFF7D248
  FFF0391D  5F11              movu.w  r1, r1
  FFF0391F  09                bra.s   loc_FFF03928  ; XREF OUT: 0xFFF03928:loc_FFF03928
loc_FFF03920:
  ; XREF IN: 0xFFF0392D(Code_Near_Jump)
  FFF03920  4715              cmp     r1, r5
  FFF03922  1C                bne.s   loc_FFF03926  ; XREF OUT: 0xFFF03926:loc_FFF03926
  FFF03923  A84B              mov.l   4[r4], r3
  FFF03925  0A                bra.s   loc_FFF0392F  ; XREF OUT: 0xFFF0392F:loc_FFF0392F
loc_FFF03926:
  ; XREF IN: 0xFFF03922(Code_Near_Jump)
  FFF03926  6284              add     #8, r4
loc_FFF03928:
  ; XREF IN: 0xFFF0391F(Code_Near_Jump)
  FFF03928  5845              movu.b  [r4], r5
  FFF0392A  7555FF            cmp     #-1, r5
  FFF0392D  21F3              bne.b   loc_FFF03920  ; XREF OUT: 0xFFF03920:loc_FFF03920
loc_FFF0392F:
  ; XREF IN: 0xFFF03925(Code_Near_Jump)
  FFF0392F  EF31              mov.l   r3, r1
  FFF03931  02                rts
