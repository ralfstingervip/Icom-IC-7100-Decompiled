; ============================================================================
; Function: sub_FFF58F90
; Address:  0xFFF58F90 - 0xFFF58FDE (size=78 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF50BE0 (sub_FFF50BD4) [Code_Near_Call]
;   <- 0xFFF50CDF (sub_FFF50CD1) [Code_Near_Call]
;   <- 0xFFF50CF0 (sub_FFF50CD1) [Code_Near_Call]
;   <- 0xFFF50CFB (sub_FFF50CD1) [Code_Near_Call]
;   <- 0xFFF51042 (sub_FFF37B36) [Code_Near_Call]
;   <- 0xFFF51065 (sub_FFF37B36) [Code_Near_Call]
;   <- 0xFFF51891 (sub_FFF5185C) [Code_Near_Call]
;   <- 0xFFF51CC9 (sub_FFF51CB3) [Code_Near_Call]
;   <- 0xFFF57165 (sub_FFF57144) [Code_Near_Call]
;   <- 0xFFF58CF7 (sub_FFF58CD1) [Code_Near_Call]
;   <- 0xFFF59889 (sub_FFF4D0E7) [Code_Near_Call]
;   <- 0xFFF5990A (sub_FFF4D0F5) [Code_Near_Call]
;   <- 0xFFF5997F (sub_FFF59960) [Code_Near_Call]
; ============================================================================

sub_FFF58F90:
  ; XREF IN: 0xFFF50BE0(Code_Near_Call), 0xFFF50CDF(Code_Near_Call), 0xFFF50CF0(Code_Near_Call), 0xFFF50CFB(Code_Near_Call), 0xFFF51042(Code_Near_Call), 0xFFF51065(Code_Near_Call), 0xFFF51891(Code_Near_Call), 0xFFF51CC9(Code_Near_Call), ... (+5)
  FFF58F90  FB526C430000      mov.l   #byte_436C, r5  ; XREF OUT: 0x0000436C:byte_436C
  FFF58F96  5C5F              movu.w  [r5], r15
  FFF58F98  5B11              movu.b  r1, r1
  FFF58F9A  6603              mov.l   #0, r3
  FFF58F9C  610F              cmp     #0, r15
  FFF58F9E  203D              beq.b   loc_FFF58FDB  ; XREF OUT: 0xFFF58FDB:loc_FFF58FDB
  FFF58FA0  FB22A1CE0000      mov.l   #byte_CEA1, r2  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF58FA6  FED125            movu.w  [r1, r2], r5
  FFF58FA9  76058403          cmp     #384h, r5
  FFF58FAD  222E              bgeu.b  loc_FFF58FDB  ; XREF OUT: 0xFFF58FDB:loc_FFF58FDB
  FFF58FAF  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58FB5  FDC114            shll    #1, r1, r4
  FFF58FB8  4B45              add     r4, r5
  FFF58FBA  5E548503          movu.w  70Ah[r5], r4
loc_FFF58FBE:
  ; XREF IN: 0xFFF58FCE(Code_Near_Jump)
  FFF58FBE  755118            cmp     #18h, r1
  FFF58FC1  2812              bge.b   loc_FFF58FD3  ; XREF OUT: 0xFFF58FD3:loc_FFF58FD3
  FFF58FC3  6211              add     #1, r1
  FFF58FC5  5B11              movu.b  r1, r1
  FFF58FC7  FED125            movu.w  [r1, r2], r5
  FFF58FCA  76058403          cmp     #384h, r5
  FFF58FCE  22F0              bgeu.b  loc_FFF58FBE  ; XREF OUT: 0xFFF58FBE:loc_FFF58FBE
  FFF58FD0  FF0345            sub     r4, r5, r3
loc_FFF58FD3:
  ; XREF IN: 0xFFF58FC1(Code_Near_Jump)
  FFF58FD3  5F33              movu.w  r3, r3
  FFF58FD5  6103              cmp     #0, r3
  FFF58FD7  1C                bne.s   loc_FFF58FDB  ; XREF OUT: 0xFFF58FDB:loc_FFF58FDB
  FFF58FD8  FF034F            sub     r4, r15, r3
loc_FFF58FDB:
  ; XREF IN: 0xFFF58F9E(Code_Near_Jump), 0xFFF58FAD(Code_Near_Jump), 0xFFF58FD7(Code_Near_Jump)
  FFF58FDB  5F31              movu.w  r3, r1
  FFF58FDD  02                rts
