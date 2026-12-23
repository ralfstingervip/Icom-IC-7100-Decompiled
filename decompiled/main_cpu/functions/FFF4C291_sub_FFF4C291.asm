; ============================================================================
; Function: sub_FFF4C291
; Address:  0xFFF4C291 - 0xFFF4C334 (size=163 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF4C334 (sub_FFF4C334) [Code_Near_Call]
;   -> 0xFFF4EECD (sub_FFF4EECD) [Code_Near_Call]
;   -> 0xFFF4E555 (sub_FFF4E555) [Code_Near_Call]
;   -> 0xFFF4BD5A (sub_FFF4BD5A) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
; ============================================================================

sub_FFF4C291:
  ; XREF IN: 0xFFF4C1D7(Data_Offset), 0xFFF4C20B(Data_Offset), 0xFFF4C23F(Data_Offset), 0xFFF4C268(Data_Offset)
  FFF4C291  6E69              pushm   r6-r9
  FFF4C293  EF29              mov.l   r2, r9
  FFF4C295  EF18              mov.l   r1, r8
  FFF4C297  059D26FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C29B  057727FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C29F  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C2A5  594597            movu.b  97h[r4], r5
  FFF4C2A8  6105              cmp     #0, r5
  FFF4C2AA  2010              beq.b   loc_FFF4C2BA  ; XREF OUT: 0xFFF4C2BA:loc_FFF4C2BA
  FFF4C2AC  6115              cmp     #1, r5
  FFF4C2AE  201A              beq.b   loc_FFF4C2C8  ; XREF OUT: 0xFFF4C2C8:loc_FFF4C2C8
  FFF4C2B0  6125              cmp     #2, r5
  FFF4C2B2  202C              beq.b   loc_FFF4C2DE  ; XREF OUT: 0xFFF4C2DE:loc_FFF4C2DE
  FFF4C2B4  6155              cmp     #5, r5
  FFF4C2B6  2045              beq.b   loc_FFF4C2FB  ; XREF OUT: 0xFFF4C2FB:loc_FFF4C2FB
  FFF4C2B8  2E70              bra.b   loc_FFF4C328  ; XREF OUT: 0xFFF4C328:loc_FFF4C328
loc_FFF4C2BA:
  ; XREF IN: 0xFFF4C2AA(Code_Near_Jump)
  FFF4C2BA  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C2C0  EF82              mov.l   r8, r2
  FFF4C2C2  0548B800          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4C2C6  2E62              bra.b   loc_FFF4C328  ; XREF OUT: 0xFFF4C328:loc_FFF4C328
loc_FFF4C2C8:
  ; XREF IN: 0xFFF4C2AE(Code_Near_Jump)
  FFF4C2C8  FB12D7D50000      mov.l   #byte_D5D7, r1  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4C2CE  EF82              mov.l   r8, r2
  FFF4C2D0  EF17              mov.l   r1, r7
  FFF4C2D2  0538B800          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4C2D6  FB62DED50000      mov.l   #byte_D5DE, r6  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4C2DC  2E16              bra.b   loc_FFF4C2F2  ; XREF OUT: 0xFFF4C2F2:loc_FFF4C2F2
loc_FFF4C2DE:
  ; XREF IN: 0xFFF4C2B2(Code_Near_Jump)
  FFF4C2DE  FB12DED50000      mov.l   #byte_D5DE, r1  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4C2E4  EF82              mov.l   r8, r2
  FFF4C2E6  EF16              mov.l   r1, r6
  FFF4C2E8  0522B800          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF4C2EC  FB72D7D50000      mov.l   #byte_D5D7, r7  ; XREF OUT: 0x0000D5D7:byte_D5D7
loc_FFF4C2F2:
  ; XREF IN: 0xFFF4C2DC(Code_Near_Jump)
  FFF4C2F2  EF62              mov.l   r6, r2
  FFF4C2F4  EF71              mov.l   r7, r1
  FFF4C2F6  393E00            bsr.w   sub_FFF4C334  ; XREF OUT: 0xFFF4C334:sub_FFF4C334
  FFF4C2F9  2E2F              bra.b   loc_FFF4C328  ; XREF OUT: 0xFFF4C328:loc_FFF4C328
loc_FFF4C2FB:
  ; XREF IN: 0xFFF4C2B6(Code_Near_Jump)
  FFF4C2FB  5942B0            movu.b  0B0h[r4], r2
  FFF4C2FE  EF81              mov.l   r8, r1
  FFF4C300  05CD2B00          bsr.a   sub_FFF4EECD  ; XREF OUT: 0xFFF4EECD:sub_FFF4EECD
  FFF4C304  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C30A  5941B0            movu.b  0B0h[r4], r1
  FFF4C30D  FB3297C70000      mov.l   #byte_C797, r3  ; XREF OUT: 0x0000C797:byte_C797
  FFF4C313  453101            cmp     1[r3], r1
  FFF4C316  1F                bne.s   loc_FFF4C31D  ; XREF OUT: 0xFFF4C31D:loc_FFF4C31D
  FFF4C317  EF82              mov.l   r8, r2
  FFF4C319  053C2200          bsr.a   sub_FFF4E555  ; XREF OUT: 0xFFF4E555:sub_FFF4E555
loc_FFF4C31D:
  ; XREF IN: 0xFFF4C316(Code_Near_Jump)
  FFF4C31D  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF4C323  5C51              movu.w  [r5], r1
  FFF4C325  3935FA            bsr.w   sub_FFF4BD5A  ; XREF OUT: 0xFFF4BD5A:sub_FFF4BD5A
loc_FFF4C328:
  ; XREF IN: 0xFFF4C2B8(Code_Near_Jump), 0xFFF4C2C6(Code_Near_Jump), 0xFFF4C2F9(Code_Near_Jump)
  FFF4C328  05D72BFF          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF4C32C  F89404            mov.b   #4, [r9]
  FFF4C32F  6611              mov.l   #1, r1
  FFF4C331  3F6904            rtsd    #10h, r6-r9
