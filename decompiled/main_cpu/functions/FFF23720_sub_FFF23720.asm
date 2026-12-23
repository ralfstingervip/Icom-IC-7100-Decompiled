; ============================================================================
; Function: sub_FFF23720
; Address:  0xFFF23720 - 0xFFF23764 (size=68 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF23764 (sub_FFF23764) [Code_Near_Call]
;   -> 0xFFF29C00 (sub_FFF29C00) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF23720:
  ; XREF IN: 0xFFF23709(Data_Offset)
  FFF23720  7EA6              push.l  r6
  FFF23722  0512B201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF23726  05ECB201          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2372A  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF23730  393400            bsr.w   sub_FFF23764  ; XREF OUT: 0xFFF23764:sub_FFF23764
  FFF23733  FB420FD60000      mov.l   #byte_D60F, r4  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF23739  5845              movu.b  [r4], r5
  FFF2373B  EF16              mov.l   r1, r6
  FFF2373D  6125              cmp     #2, r5
  FFF2373F  11                beq.s   loc_FFF23748  ; XREF OUT: 0xFFF23748:loc_FFF23748
  FFF23740  05C06400          bsr.a   sub_FFF29C00  ; XREF OUT: 0xFFF29C00:sub_FFF29C00
  FFF23744  C361              mov.b   r1, [r6]
  FFF23746  2E11              bra.b   loc_FFF23757  ; XREF OUT: 0xFFF23757:loc_FFF23757
loc_FFF23748:
  ; XREF IN: 0xFFF2373F(Code_Near_Jump)
  FFF23748  F86400            mov.b   #0, [r6]
  FFF2374B  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF23751  F15805            bclr    #0, 5[r5].b
  FFF23754  F15F06            bclr    #7, 6[r5].b
loc_FFF23757:
  ; XREF IN: 0xFFF23746(Code_Near_Jump)
  FFF23757  05A1B701          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF2375B  058ABCFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF2375F  6631              mov.l   #3, r1
  FFF23761  3F6601            rtsd    #4, r6-r6
