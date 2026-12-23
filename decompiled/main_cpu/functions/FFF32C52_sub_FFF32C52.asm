; ============================================================================
; Function: sub_FFF32C52
; Address:  0xFFF32C52 - 0xFFF32C92 (size=64 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF329EA (sub_FFF329EA) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF32C52:
  ; XREF IN: 0xFFF81804(Data_Offset), 0xFFF819FC(Data_Offset), 0xFFF81A04(Data_Offset), 0xFFF81A0C(Data_Offset)
  FFF32C52  7EA6              push.l  r6
  FFF32C54  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF32C5A  5DF505            movu.w  0Ah[r15], r5
  FFF32C5D  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF32C63  7152DB            add     #-25h, r5, r2
  FFF32C66  EF61              mov.l   r6, r1
  FFF32C68  5F22              movu.w  r2, r2
  FFF32C6A  394DBA            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF32C6D  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF32C73  5DF405            movu.w  0Ah[r15], r4
  FFF32C76  F969010101        mov.w   #101h, 2[r6]
  FFF32C7B  716304            add     #4, r6, r3
  FFF32C7E  716105            add     #5, r6, r1
  FFF32C81  754246            mov.l   #46h, r2 ; 'F'
  FFF32C84  3966FD            bsr.w   sub_FFF329EA  ; XREF OUT: 0xFFF329EA:sub_FFF329EA
  FFF32C87  71624B            add     #4Bh, r6, r2 ; 'K'
  FFF32C8A  6601              mov.l   #0, r1
  FFF32C8C  7EB6              pop     r6
  FFF32C8E  049123FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
