; ============================================================================
; Function: sub_FFF66955
; Address:  0xFFF66955 - 0xFFF669B8 (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6700F (sub_FFF66F6B) [Code_Near_Call]
; ============================================================================

sub_FFF66955:
  ; XREF IN: 0xFFF6700F(Code_Near_Call)
  FFF66955  6E6C              pushm   r6-r12
  FFF66957  6608              mov.l   #0, r8
  FFF66959  66AB              mov.l   #0Ah, r11
  FFF6695B  FB92F0200000      mov.l   #byte_20F0, r9  ; XREF OUT: 0x000020F0:byte_20F0
  FFF66961  EF8A              mov.l   r8, r10
  FFF66963  EFB7              mov.l   r11, r7
  FFF66965  71960A            add     #0Ah, r9, r6
  FFF66968  5B1C              movu.b  r1, r12
loc_FFF6696A:
  ; XREF IN: 0xFFF669B3(Code_Near_Jump)
  FFF6696A  5895              movu.b  [r9], r5
  FFF6696C  7555FF            cmp     #-1, r5
  FFF6696F  2046              beq.b   loc_FFF669B5  ; XREF OUT: 0xFFF669B5:loc_FFF669B5
  FFF66971  EF54              mov.l   r5, r4
  FFF66973  FB32981E0000      mov.l   #byte_1E98, r3  ; XREF OUT: 0x00001E98:byte_1E98
  FFF66979  75143C            mul     #3Ch, r4 ; '<'
  FFF6697C  FEC435            movu.b  [r4, r3], r5
  FFF6697F  47C5              cmp     r12, r5
  FFF66981  2126              bne.b   loc_FFF669A7  ; XREF OUT: 0xFFF669A7:loc_FFF669A7
  FFF66983  6108              cmp     #0, r8
  FFF66985  2030              beq.b   loc_FFF669B5  ; XREF OUT: 0xFFF669B5:loc_FFF669B5
  FFF66987  6603              mov.l   #0, r3
  FFF66989  5B72              movu.b  r7, r2
  FFF6698B  FB42F0200000      mov.l   #byte_20F0, r4  ; XREF OUT: 0x000020F0:byte_20F0
  FFF66991  09                bra.s   loc_FFF6699A  ; XREF OUT: 0xFFF6699A:loc_FFF6699A
loc_FFF66992:
  ; XREF IN: 0xFFF6699C(Code_Near_Jump)
  FFF66992  FEC845            movu.b  [r8, r4], r5
  FFF66995  6213              add     #1, r3
  FFF66997  FD2045            mov.b   r5, [r4+]
loc_FFF6699A:
  ; XREF IN: 0xFFF66991(Code_Near_Jump)
  FFF6699A  4723              cmp     r2, r3
  FFF6699C  29F6              blt.b   loc_FFF66992  ; XREF OUT: 0xFFF66992:loc_FFF66992
  FFF6699E  EF61              mov.l   r6, r1
  FFF669A0  EFA3              mov.l   r10, r3
  FFF669A2  7542FF            mov.l   #-1, r2
  FFF669A5  7F88              sstr.b
loc_FFF669A7:
  ; XREF IN: 0xFFF66981(Code_Near_Jump)
  FFF669A7  6218              add     #1, r8
  FFF669A9  6017              sub     #1, r7
  FFF669AB  6219              add     #1, r9
  FFF669AD  6016              sub     #1, r6
  FFF669AF  621A              add     #1, r10
  FFF669B1  601B              sub     #1, r11
  FFF669B3  21B7              bne.b   loc_FFF6696A  ; XREF OUT: 0xFFF6696A:loc_FFF6696A
loc_FFF669B5:
  ; XREF IN: 0xFFF6696F(Code_Near_Jump), 0xFFF66985(Code_Near_Jump)
  FFF669B5  3F6C07            rtsd    #1Ch, r6-r12
