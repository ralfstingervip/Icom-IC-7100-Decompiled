; ============================================================================
; Function: sub_FFF30939
; Address:  0xFFF30939 - 0xFFF3096C (size=51 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF31101 (sub_FFF31101) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF30939:
  ; XREF IN: 0xFFF81A4C(Data_Offset)
  FFF30939  7EA6              push.l  r6
  FFF3093B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF30941  B94D              movu.w  0Ah[r4], r5
  FFF30943  FB6217B20000      mov.l   #byte_B217, r6  ; XREF OUT: 0x0000B217:byte_B217
  FFF30949  7152DB            add     #-25h, r5, r2
  FFF3094C  EF61              mov.l   r6, r1
  FFF3094E  5F22              movu.w  r2, r2
  FFF30950  3967DD            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF30953  F969010101        mov.w   #101h, 2[r6]
  FFF30958  F9642400          mov.b   #0, 24h[r6]
  FFF3095C  6611              mov.l   #1, r1
  FFF3095E  39A307            bsr.w   sub_FFF31101  ; XREF OUT: 0xFFF31101:sub_FFF31101
  FFF30961  716258            add     #58h, r6, r2 ; 'X'
  FFF30964  6601              mov.l   #0, r1
  FFF30966  7EB6              pop     r6
  FFF30968  04B746FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
