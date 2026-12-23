; ============================================================================
; Function: sub_FFF173E9
; Address:  0xFFF173E9 - 0xFFF17430 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF166B2 (sub_FFF16649) [Code_Near_Call]
; ============================================================================

sub_FFF173E9:
  ; XREF IN: 0xFFF166B2(Code_Near_Call)
  FFF173E9  7EA6              push.l  r6
  FFF173EB  5815              movu.b  [r1], r5
  FFF173ED  FB225487F8FF      mov.l   #unk_FFF88754, r2  ; XREF OUT: 0xFFF88754:unk_FFF88754
  FFF173F3  6C85              shll    #8, r5
  FFF173F5  551501            or      1[r1], r5
  FFF173F8  754167            mov.l   #67h, r1 ; 'g'
  FFF173FB  5F56              movu.w  r5, r6
loc_FFF173FD:
  ; XREF IN: 0xFFF17424(Code_Near_Jump)
  FFF173FD  B0A5              movu.b  2[r2], r5
  FFF173FF  582F              movu.b  [r2], r15
  FFF17401  6C85              shll    #8, r5
  FFF17403  552503            or      3[r2], r5
  FFF17406  6C8F              shll    #8, r15
  FFF17408  5F53              movu.w  r5, r3
  FFF1740A  552F01            or      1[r2], r15
  FFF1740D  4763              cmp     r6, r3
  FFF1740F  2911              blt.b   loc_FFF17420  ; XREF OUT: 0xFFF17420:loc_FFF17420
  FFF17411  5FF4              movu.w  r15, r4
  FFF17413  4764              cmp     r6, r4
  FFF17415  2A11              bgt.b   loc_FFF17426  ; XREF OUT: 0xFFF17426:loc_FFF17426
  FFF17417  FF05F6            sub     r15, r6, r5
  FFF1741A  06C92502          add     4[r2].uw, r5
  FFF1741E  2E0D              bra.b   loc_FFF1742B  ; XREF OUT: 0xFFF1742B:loc_FFF1742B
loc_FFF17420:
  ; XREF IN: 0xFFF1740F(Code_Near_Jump)
  FFF17420  6262              add     #6, r2
  FFF17422  6011              sub     #1, r1
  FFF17424  21D9              bne.b   loc_FFF173FD  ; XREF OUT: 0xFFF173FD:loc_FFF173FD
loc_FFF17426:
  ; XREF IN: 0xFFF17415(Code_Near_Jump)
  FFF17426  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF1742B:
  ; XREF IN: 0xFFF1741E(Code_Near_Jump)
  FFF1742B  5F51              movu.w  r5, r1
  FFF1742D  3F6601            rtsd    #4, r6-r6
