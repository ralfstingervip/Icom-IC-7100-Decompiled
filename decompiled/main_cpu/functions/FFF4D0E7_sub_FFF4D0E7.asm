; ============================================================================
; Function: sub_FFF4D0E7
; Address:  0xFFF4D0E7 - 0xFFF4D0F5 (size=144 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF3C95C (sub_FFF3C954) [Code_Near_Call]
;   <- 0xFFF4D228 (sub_FFF4D226) [Code_Near_Jump]
;   <- 0xFFF51A33 (sub_FFF51A23) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D0E7..0xFFF4D0F5 ---
sub_FFF4D0E7:
  ; XREF IN: 0xFFF3C95C(Code_Near_Call), 0xFFF51A33(Code_Near_Call)
  FFF4D0E7  5B11              movu.b  r1, r1
  FFF4D0E9  6101              cmp     #0, r1
  FFF4D0EB  14                beq.s   loc_FFF4D0EF  ; XREF OUT: 0xFFF4D0EF:loc_FFF4D0EF
  FFF4D0EC  6621              mov.l   #2, r1
  FFF4D0EE  0B                bra.s   loc_FFF4D0F1  ; XREF OUT: 0xFFF4D0F1:loc_FFF4D0F1
loc_FFF4D0EF:
  ; XREF IN: 0xFFF4D0EB(Code_Near_Jump)
  FFF4D0EF  6611              mov.l   #1, r1
loc_FFF4D0F1:
  ; XREF IN: 0xFFF4D0EE(Code_Near_Jump)
  FFF4D0F1  0474C700          bra.a   loc_FFF59865  ; XREF OUT: 0xFFF59865:loc_FFF59865
; --- Chunk 0xFFF59865..0xFFF598E7 ---
loc_FFF59865:
  ; XREF IN: 0xFFF4D0F1(Code_Near_Jump), 0xFFF4D228(Code_Near_Jump)
  FFF59865  6E6C              pushm   r6-r12
  FFF59867  6607              mov.l   #0, r7
  FFF59869  EF79              mov.l   r7, r9
  FFF5986B  5B1C              movu.b  r1, r12
  FFF5986D  754B19            mov.l   #19h, r11
  FFF59870  FB82A1CE0000      mov.l   #byte_CEA1, r8  ; XREF OUT: 0x0000CEA1:byte_CEA1
loc_FFF59876:
  ; XREF IN: 0xFFF598E0(Code_Near_Jump)
  FFF59876  5C86              movu.w  [r8], r6
  FFF59878  FB326C430000      mov.l   #byte_436C, r3  ; XREF OUT: 0x0000436C:byte_436C
  FFF5987E  06C436            cmp     [r3].uw, r6
  FFF59881  2859              bge.b   loc_FFF598DA  ; XREF OUT: 0xFFF598DA:loc_FFF598DA
  FFF59883  610C              cmp     #0, r12
  FFF59885  2053              beq.b   loc_FFF598D8  ; XREF OUT: 0xFFF598D8:loc_FFF598D8
  FFF59887  5B91              movu.b  r9, r1
  FFF59889  3907F7            bsr.w   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF5988C  4B61              add     r6, r1
  FFF5988E  5F1A              movu.w  r1, r10
  FFF59890  611C              cmp     #1, r12
  FFF59892  2034              beq.b   loc_FFF598C6  ; XREF OUT: 0xFFF598C6:loc_FFF598C6
  FFF59894  612C              cmp     #2, r12
  FFF59896  211D              bne.b   loc_FFF598B3  ; XREF OUT: 0xFFF598B3:loc_FFF598B3
loc_FFF59898:
  ; XREF IN: 0xFFF598B1(Code_Near_Jump)
  FFF59898  5F66              movu.w  r6, r6
  FFF5989A  47A6              cmp     r10, r6
  FFF5989C  283E              bge.b   loc_FFF598DA  ; XREF OUT: 0xFFF598DA:loc_FFF598DA
  FFF5989E  EF61              mov.l   r6, r1
  FFF598A0  39E2F3            bsr.w   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF598A3  6101              cmp     #0, r1
  FFF598A5  12                beq.s   loc_FFF598AF  ; XREF OUT: 0xFFF598AF:loc_FFF598AF
  FFF598A6  EF61              mov.l   r6, r1
  FFF598A8  39A5F4            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF598AB  6101              cmp     #0, r1
  FFF598AD  212B              bne.b   loc_FFF598D8  ; XREF OUT: 0xFFF598D8:loc_FFF598D8
loc_FFF598AF:
  ; XREF IN: 0xFFF598A5(Code_Near_Jump)
  FFF598AF  6216              add     #1, r6
  FFF598B1  2EE7              bra.b   loc_FFF59898  ; XREF OUT: 0xFFF59898:loc_FFF59898
loc_FFF598B3:
  ; XREF IN: 0xFFF59896(Code_Near_Jump), 0xFFF598C4(Code_Near_Jump)
  FFF598B3  5F66              movu.w  r6, r6
  FFF598B5  47A6              cmp     r10, r6
  FFF598B7  2823              bge.b   loc_FFF598DA  ; XREF OUT: 0xFFF598DA:loc_FFF598DA
  FFF598B9  EF61              mov.l   r6, r1
  FFF598BB  39AAF4            bsr.w   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF598BE  6101              cmp     #0, r1
  FFF598C0  2118              bne.b   loc_FFF598D8  ; XREF OUT: 0xFFF598D8:loc_FFF598D8
  FFF598C2  6216              add     #1, r6
  FFF598C4  2EEF              bra.b   loc_FFF598B3  ; XREF OUT: 0xFFF598B3:loc_FFF598B3
loc_FFF598C6:
  ; XREF IN: 0xFFF59892(Code_Near_Jump), 0xFFF598D6(Code_Near_Jump)
  FFF598C6  5F66              movu.w  r6, r6
  FFF598C8  47A6              cmp     r10, r6
  FFF598CA  2810              bge.b   loc_FFF598DA  ; XREF OUT: 0xFFF598DA:loc_FFF598DA
  FFF598CC  EF61              mov.l   r6, r1
  FFF598CE  397FF4            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF598D1  6101              cmp     #0, r1
  FFF598D3  1D                bne.s   loc_FFF598D8  ; XREF OUT: 0xFFF598D8:loc_FFF598D8
  FFF598D4  6216              add     #1, r6
  FFF598D6  2EF0              bra.b   loc_FFF598C6  ; XREF OUT: 0xFFF598C6:loc_FFF598C6
loc_FFF598D8:
  ; XREF IN: 0xFFF59885(Code_Near_Jump), 0xFFF598AD(Code_Near_Jump), 0xFFF598C0(Code_Near_Jump), 0xFFF598D3(Code_Near_Jump)
  FFF598D8  6217              add     #1, r7
loc_FFF598DA:
  ; XREF IN: 0xFFF59881(Code_Near_Jump), 0xFFF5989C(Code_Near_Jump), 0xFFF598B7(Code_Near_Jump), 0xFFF598CA(Code_Near_Jump)
  FFF598DA  6219              add     #1, r9
  FFF598DC  6228              add     #2, r8
  FFF598DE  601B              sub     #1, r11
  FFF598E0  2196              bne.b   loc_FFF59876  ; XREF OUT: 0xFFF59876:loc_FFF59876
  FFF598E2  5B71              movu.b  r7, r1
  FFF598E4  3F6C07            rtsd    #1Ch, r6-r12
