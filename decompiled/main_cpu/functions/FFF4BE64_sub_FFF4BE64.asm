; ============================================================================
; Function: sub_FFF4BE64
; Address:  0xFFF4BE64 - 0xFFF4BF3A (size=214 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4BD30 (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BD46 (sub_FFF4BD36) [Code_Near_Jump]
; Callees (7):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF59742 (sub_FFF59742) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
;   -> 0xFFF58EA6 (sub_FFF58EA6) [Code_Near_Call]
;   -> 0xFFF58E7A (sub_FFF58E7A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEA4: 'GW              '
; ============================================================================

sub_FFF4BE64:
  ; XREF IN: 0xFFF4BD30(Code_Near_Call), 0xFFF4BD46(Code_Near_Jump)
  FFF4BE64  6E6C              pushm   r6-r12
  FFF4BE66  05CE2AFF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4BE6A  05A82BFF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4BE6E  FB92D7D50000      mov.l   #byte_D5D7, r9  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4BE74  664C              mov.l   #4, r12
  FFF4BE76  FBA2FE390000      mov.l   #byte_39FE, r10  ; XREF OUT: 0x000039FE:byte_39FE
  FFF4BE7C  FB62FC080000      mov.l   #byte_8FC, r6  ; XREF OUT: 0x000008FC:byte_8FC
  FFF4BE82  FB72063A0000      mov.l   #byte_3A06, r7  ; XREF OUT: 0x00003A06:byte_3A06
  FFF4BE88  FB82463A0000      mov.l   #byte_3A46, r8  ; XREF OUT: 0x00003A46:byte_3A46
  FFF4BE8E  FBB2663A0000      mov.l   #byte_3A66, r11  ; XREF OUT: 0x00003A66:byte_3A66
loc_FFF4BE94:
  ; XREF IN: 0xFFF4BF34(Code_Near_Jump)
  FFF4BE94  5CA5              movu.w  [r10], r5
  FFF4BE96  7705FFFF00        cmp     #0FFFFh, r5
  FFF4BE9B  3A8B00            beq.w   loc_FFF4BF26  ; XREF OUT: 0xFFF4BF26:loc_FFF4BF26
  FFF4BE9E  6105              cmp     #0, r5
  FFF4BEA0  2120              bne.b   loc_FFF4BEC0  ; XREF OUT: 0xFFF4BEC0:loc_FFF4BEC0
  FFF4BEA2  EF71              mov.l   r7, r1
  FFF4BEA4  754310            mov.l   #10h, r3
  FFF4BEA7  754220            mov.l   #20h, r2 ; ' '
  FFF4BEAA  7F88              sstr.b
  FFF4BEAC  EF81              mov.l   r8, r1
  FFF4BEAE  6683              mov.l   #8, r3
  FFF4BEB0  754220            mov.l   #20h, r2 ; ' '
  FFF4BEB3  7F88              sstr.b
  FFF4BEB5  EFB1              mov.l   r11, r1
  FFF4BEB7  6683              mov.l   #8, r3
  FFF4BEB9  754220            mov.l   #20h, r2 ; ' '
  FFF4BEBC  7F88              sstr.b
  FFF4BEBE  2E66              bra.b   loc_FFF4BF24  ; XREF OUT: 0xFFF4BF24:loc_FFF4BF24
loc_FFF4BEC0:
  ; XREF IN: 0xFFF4BEA0(Code_Near_Jump)
  FFF4BEC0  6115              cmp     #1, r5
  FFF4BEC2  2140              bne.b   loc_FFF4BF02  ; XREF OUT: 0xFFF4BF02:loc_FFF4BF02
  FFF4BEC4  EF71              mov.l   r7, r1
  FFF4BEC6  FB22A4EEF9FF      mov.l   #aGw_0, r2; "GW              "  ; XREF OUT: 0xFFF9EEA4:aGw_0
  FFF4BECC  754310            mov.l   #10h, r3
  FFF4BECF  7F8F              smovf
  FFF4BED1  EFB1              mov.l   r11, r1
  FFF4BED3  6683              mov.l   #8, r3
  FFF4BED5  754220            mov.l   #20h, r2 ; ' '
  FFF4BED8  7F88              sstr.b
  FFF4BEDA  FB52FA390000      mov.l   #byte_39FA, r5  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BEE0  EF81              mov.l   r8, r1
  FFF4BEE2  F55496            btst    #4, 96h[r5].b
  FFF4BEE5  2111              bne.b   loc_FFF4BEF6  ; XREF OUT: 0xFFF4BEF6:loc_FFF4BEF6
  FFF4BEE7  FB42FA390000      mov.l   #byte_39FA, r4  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BEED  5D424A            movu.w  94h[r4], r2
  FFF4BEF0  0552D800          bsr.a   sub_FFF59742  ; XREF OUT: 0xFFF59742:sub_FFF59742
  FFF4BEF4  2E30              bra.b   loc_FFF4BF24  ; XREF OUT: 0xFFF4BF24:loc_FFF4BF24
loc_FFF4BEF6:
  ; XREF IN: 0xFFF4BEE5(Code_Near_Jump)
  FFF4BEF6  EF92              mov.l   r9, r2
  FFF4BEF8  0575BC00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4BEFC  F9840747          mov.b   #47h, 7[r8] ; 'G'
  FFF4BF00  2E24              bra.b   loc_FFF4BF24  ; XREF OUT: 0xFFF4BF24:loc_FFF4BF24
loc_FFF4BF02:
  ; XREF IN: 0xFFF4BEC2(Code_Near_Jump)
  FFF4BF02  6025              sub     #2, r5
  FFF4BF04  EF71              mov.l   r7, r1
  FFF4BF06  5F52              movu.w  r5, r2
  FFF4BF08  0546CF00          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF4BF0C  5CA5              movu.w  [r10], r5
  FFF4BF0E  EF81              mov.l   r8, r1
  FFF4BF10  6025              sub     #2, r5
  FFF4BF12  5F52              movu.w  r5, r2
  FFF4BF14  0592CF00          bsr.a   sub_FFF58EA6  ; XREF OUT: 0xFFF58EA6:sub_FFF58EA6
  FFF4BF18  5CA5              movu.w  [r10], r5
  FFF4BF1A  EFB1              mov.l   r11, r1
  FFF4BF1C  6025              sub     #2, r5
  FFF4BF1E  5F52              movu.w  r5, r2
  FFF4BF20  055ACF00          bsr.a   sub_FFF58E7A  ; XREF OUT: 0xFFF58E7A:sub_FFF58E7A
loc_FFF4BF24:
  ; XREF IN: 0xFFF4BEBE(Code_Near_Jump), 0xFFF4BEF4(Code_Near_Jump), 0xFFF4BF00(Code_Near_Jump)
  FFF4BF24  5CA5              movu.w  [r10], r5
loc_FFF4BF26:
  ; XREF IN: 0xFFF4BE9B(Code_Near_Jump)
  FFF4BF26  FD2165            mov.w   r5, [r6+]
  FFF4BF29  628B              add     #8, r11
  FFF4BF2B  6288              add     #8, r8
  FFF4BF2D  717710            add     #10h, r7, r7
  FFF4BF30  622A              add     #2, r10
  FFF4BF32  601C              sub     #1, r12
  FFF4BF34  3B60FF            bne.w   loc_FFF4BE94  ; XREF OUT: 0xFFF4BE94:loc_FFF4BE94
  FFF4BF37  3F6C07            rtsd    #1Ch, r6-r12
