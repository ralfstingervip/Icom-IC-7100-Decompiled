; ============================================================================
; Function: sub_FFF46310
; Address:  0xFFF46310 - 0xFFF46395 (size=133 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46177 (sub_FFF46159) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF464B5 (sub_FFF464B5) [Code_Near_Call]
;   -> 0xFFF46499 (sub_FFF46499) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Jump]
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF445A6 (sub_FFF445A6) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Call]
;   -> 0xFFF461A7 (sub_FFF461A7) [Code_Near_Jump]
;   -> 0xFFF46306 (sub_FFF46306) [Code_Near_Jump]
; ============================================================================

sub_FFF46310:
  ; XREF IN: 0xFFF46177(Code_Near_Call)
  FFF46310  FB32D0E70000      mov.l   #byte_E7D0, r3  ; XREF OUT: 0x0000E7D0:byte_E7D0
  FFF46316  5834              movu.b  [r3], r4
  FFF46318  453401            cmp     1[r3], r4
  FFF4631B  2115              bne.b   loc_FFF46330  ; XREF OUT: 0xFFF46330:loc_FFF46330
  FFF4631D  399801            bsr.w   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF46320  6111              cmp     #1, r1
  FFF46322  2172              bne.b   loc_FFF46394  ; XREF OUT: 0xFFF46394:loc_FFF46394
  FFF46324  397501            bsr.w   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF46327  6101              cmp     #0, r1
  FFF46329  216B              bne.b   loc_FFF46394  ; XREF OUT: 0xFFF46394:loc_FFF46394
  FFF4632B  6601              mov.l   #0, r1
  FFF4632D  389601            bra.w   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
loc_FFF46330:
  ; XREF IN: 0xFFF4631B(Code_Near_Jump)
  FFF46330  05897900          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF46334  6101              cmp     #0, r1
  FFF46336  19                bne.s   loc_FFF4633F  ; XREF OUT: 0xFFF4633F:loc_FFF4633F
  FFF46337  059F0AFF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF4633B  6101              cmp     #0, r1
  FFF4633D  2054              beq.b   loc_FFF46391  ; XREF OUT: 0xFFF46391:loc_FFF46391
loc_FFF4633F:
  ; XREF IN: 0xFFF46336(Code_Near_Jump)
  FFF4633F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF46345  59458A            movu.b  8Ah[r4], r5
  FFF46348  6105              cmp     #0, r5
  FFF4634A  2023              beq.b   loc_FFF4636D  ; XREF OUT: 0xFFF4636D:loc_FFF4636D
  FFF4634C  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF46352  F457              btst    #7, [r5].b
  FFF46354  211E              bne.b   loc_FFF46372  ; XREF OUT: 0xFFF46372:loc_FFF46372
  FFF46356  FB52CC3F0000      mov.l   #byte_3FCC, r5  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF4635C  5C55              movu.w  [r5], r5
  FFF4635E  6105              cmp     #0, r5
  FFF46360  2134              bne.b   loc_FFF46394  ; XREF OUT: 0xFFF46394:loc_FFF46394
  FFF46362  0544E2FF          bsr.a   sub_FFF445A6  ; XREF OUT: 0xFFF445A6:sub_FFF445A6
  FFF46366  6101              cmp     #0, r1
  FFF46368  202C              beq.b   loc_FFF46394  ; XREF OUT: 0xFFF46394:loc_FFF46394
  FFF4636A  6611              mov.l   #1, r1
  FFF4636C  0B                bra.s   loc_FFF4636F  ; XREF OUT: 0xFFF4636F:loc_FFF4636F
loc_FFF4636D:
  ; XREF IN: 0xFFF4634A(Code_Near_Jump)
  FFF4636D  6601              mov.l   #0, r1
loc_FFF4636F:
  ; XREF IN: 0xFFF4636C(Code_Near_Jump)
  FFF4636F  395401            bsr.w   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
loc_FFF46372:
  ; XREF IN: 0xFFF46354(Code_Near_Jump)
  FFF46372  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF46378  F457              btst    #7, [r5].b
  FFF4637A  201A              beq.b   loc_FFF46394  ; XREF OUT: 0xFFF46394:loc_FFF46394
  FFF4637C  FB32D1E70000      mov.l   #byte_E7D1, r3  ; XREF OUT: 0x0000E7D1:byte_E7D1
  FFF46382  FB22D0E70000      mov.l   #byte_E7D0, r2  ; XREF OUT: 0x0000E7D0:byte_E7D0
  FFF46388  FB1208E70000      mov.l   #byte_E708, r1  ; XREF OUT: 0x0000E708:byte_E708
  FFF4638E  3819FE            bra.w   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
loc_FFF46391:
  ; XREF IN: 0xFFF4633D(Code_Near_Jump)
  FFF46391  3875FF            bra.w   sub_FFF46306  ; XREF OUT: 0xFFF46306:sub_FFF46306
loc_FFF46394:
  ; XREF IN: 0xFFF46322(Code_Near_Jump), 0xFFF46329(Code_Near_Jump), 0xFFF46360(Code_Near_Jump), 0xFFF46368(Code_Near_Jump), 0xFFF4637A(Code_Near_Jump)
  FFF46394  02                rts
