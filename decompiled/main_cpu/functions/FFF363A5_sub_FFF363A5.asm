; ============================================================================
; Function: sub_FFF363A5
; Address:  0xFFF363A5 - 0xFFF36404 (size=95 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF18AF1 (sub_FFF18A74) [Code_Near_Jump]
;   <- 0xFFF1BE18 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE40 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DEF (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F6C (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290D1 (sub_FFF28FBC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3642E (sub_FFF3642E) [Code_Near_Call]
;   -> 0xFFF36371 (sub_FFF36371) [Code_Near_Call]
;   -> 0xFFF3651D (sub_FFF3651D) [Code_Near_Call]
;   -> 0xFFF3653D (sub_FFF3653D) [Code_Near_Call]
;   -> 0xFFF36573 (sub_FFF36573) [Code_Near_Call]
; ============================================================================

sub_FFF363A5:
  ; XREF IN: 0xFFF18AF1(Code_Near_Jump), 0xFFF1BE18(Code_Near_Call), 0xFFF1CE40(Code_Near_Call), 0xFFF28DEF(Code_Near_Call), 0xFFF28F6C(Code_Near_Call), 0xFFF290D1(Code_Near_Call)
  FFF363A5  7EA6              push.l  r6
  FFF363A7  5B11              movu.b  r1, r1
  FFF363A9  398500            bsr.w   sub_FFF3642E  ; XREF OUT: 0xFFF3642E:sub_FFF3642E
  FFF363AC  FBF2CCB10000      mov.l   #byte_B1CC, r15  ; XREF OUT: 0x0000B1CC:byte_B1CC
  FFF363B2  FB6294070000      mov.l   #byte_794, r6  ; XREF OUT: 0x00000794:byte_794
  FFF363B8  58F1              movu.b  [r15], r1
  FFF363BA  5865              movu.b  [r6], r5
  FFF363BC  4751              cmp     r5, r1
  FFF363BE  2110              bne.b   loc_FFF363CE  ; XREF OUT: 0xFFF363CE:loc_FFF363CE
  FFF363C0  FB2284070000      mov.l   #byte_784, r2  ; XREF OUT: 0x00000784:byte_784
  FFF363C6  A82B              mov.l   4[r2], r3
  FFF363C8  06856301          cmp     4[r6].l, r3
  FFF363CC  200F              beq.b   loc_FFF363DB  ; XREF OUT: 0xFFF363DB:loc_FFF363DB
loc_FFF363CE:
  ; XREF IN: 0xFFF363BE(Code_Near_Jump)
  FFF363CE  39A3FF            bsr.w   sub_FFF36371  ; XREF OUT: 0xFFF36371:sub_FFF36371
  FFF363D1  FBF2CCB10000      mov.l   #byte_B1CC, r15  ; XREF OUT: 0x0000B1CC:byte_B1CC
  FFF363D7  58F1              movu.b  [r15], r1
  FFF363D9  5865              movu.b  [r6], r5
loc_FFF363DB:
  ; XREF IN: 0xFFF363CC(Code_Near_Jump)
  FFF363DB  4751              cmp     r5, r1
  FFF363DD  14                beq.s   loc_FFF363E1  ; XREF OUT: 0xFFF363E1:loc_FFF363E1
  FFF363DE  393F01            bsr.w   sub_FFF3651D  ; XREF OUT: 0xFFF3651D:sub_FFF3651D
loc_FFF363E1:
  ; XREF IN: 0xFFF363DD(Code_Near_Jump)
  FFF363E1  FB2284070000      mov.l   #byte_784, r2  ; XREF OUT: 0x00000784:byte_784
  FFF363E7  A829              mov.l   4[r2], r1
  FFF363E9  06856101          cmp     4[r6].l, r1
  FFF363ED  14                beq.s   loc_FFF363F1  ; XREF OUT: 0xFFF363F1:loc_FFF363F1
  FFF363EE  394F01            bsr.w   sub_FFF3653D  ; XREF OUT: 0xFFF3653D:sub_FFF3653D
loc_FFF363F1:
  ; XREF IN: 0xFFF363ED(Code_Near_Jump)
  FFF363F1  FB2284070000      mov.l   #byte_784, r2  ; XREF OUT: 0x00000784:byte_784
  FFF363F7  B921              movu.w  8[r2], r1
  FFF363F9  06C56104          cmp     8[r6].uw, r1
  FFF363FD  14                beq.s   loc_FFF36401  ; XREF OUT: 0xFFF36401:loc_FFF36401
  FFF363FE  397501            bsr.w   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
loc_FFF36401:
  ; XREF IN: 0xFFF363FD(Code_Near_Jump)
  FFF36401  3F6601            rtsd    #4, r6-r6
