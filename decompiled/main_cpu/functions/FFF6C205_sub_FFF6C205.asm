; ============================================================================
; Function: sub_FFF6C205
; Address:  0xFFF6C205 - 0xFFF6C232 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C243 (sub_FFF6C232) [Code_Near_Call]
; ============================================================================

sub_FFF6C205:
  ; XREF IN: 0xFFF6C243(Code_Near_Call)
  FFF6C205  6604              mov.l   #0, r4
  FFF6C207  5B33              movu.b  r3, r3
  FFF6C209  2E24              bra.b   loc_FFF6C22D  ; XREF OUT: 0xFFF6C22D:loc_FFF6C22D
loc_FFF6C20B:
  ; XREF IN: 0xFFF6C22F(Code_Near_Jump)
  FFF6C20B  5825              movu.b  [r2], r5
  FFF6C20D  755520            cmp     #20h, r5 ; ' '
  FFF6C210  2914              blt.b   loc_FFF6C224  ; XREF OUT: 0xFFF6C224:loc_FFF6C224
  FFF6C212  75557E            cmp     #7Eh, r5 ; '~'
  FFF6C215  2B0C              ble.b   loc_FFF6C221  ; XREF OUT: 0xFFF6C221:loc_FFF6C221
  FFF6C217  7555A1            cmp     #-5Fh, r5
  FFF6C21A  290A              blt.b   loc_FFF6C224  ; XREF OUT: 0xFFF6C224:loc_FFF6C224
  FFF6C21C  7555DF            cmp     #-21h, r5
  FFF6C21F  2A05              bgt.b   loc_FFF6C224  ; XREF OUT: 0xFFF6C224:loc_FFF6C224
loc_FFF6C221:
  ; XREF IN: 0xFFF6C215(Code_Near_Jump)
  FFF6C221  C315              mov.b   r5, [r1]
  FFF6C223  0C                bra.s   loc_FFF6C227  ; XREF OUT: 0xFFF6C227:loc_FFF6C227
loc_FFF6C224:
  ; XREF IN: 0xFFF6C210(Code_Near_Jump), 0xFFF6C21A(Code_Near_Jump), 0xFFF6C21F(Code_Near_Jump)
  FFF6C224  F8145F            mov.b   #5Fh, [r1] ; '_'
loc_FFF6C227:
  ; XREF IN: 0xFFF6C223(Code_Near_Jump)
  FFF6C227  6214              add     #1, r4
  FFF6C229  6211              add     #1, r1
  FFF6C22B  6212              add     #1, r2
loc_FFF6C22D:
  ; XREF IN: 0xFFF6C209(Code_Near_Jump)
  FFF6C22D  4734              cmp     r3, r4
  FFF6C22F  29DC              blt.b   loc_FFF6C20B  ; XREF OUT: 0xFFF6C20B:loc_FFF6C20B
  FFF6C231  02                rts
