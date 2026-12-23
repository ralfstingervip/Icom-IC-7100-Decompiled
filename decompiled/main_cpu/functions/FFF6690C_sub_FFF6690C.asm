; ============================================================================
; Function: sub_FFF6690C
; Address:  0xFFF6690C - 0xFFF66955 (size=73 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF66ED5 (sub_FFF66E20) [Code_Near_Call]
;   <- 0xFFF670A0 (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF670CA (sub_FFF670A6) [Code_Near_Call]
;   <- 0xFFF67376 (sub_FFF67337) [Code_Near_Call]
; ============================================================================

sub_FFF6690C:
  ; XREF IN: 0xFFF66ED5(Code_Near_Call), 0xFFF670A0(Code_Near_Call), 0xFFF670CA(Code_Near_Call), 0xFFF67376(Code_Near_Call)
  FFF6690C  7EA6              push.l  r6
  FFF6690E  5B16              movu.b  r1, r6
  FFF66910  FB12F0200000      mov.l   #byte_20F0, r1  ; XREF OUT: 0x000020F0:byte_20F0
  FFF66916  711F09            add     #9, r1, r15
  FFF66919  6602              mov.l   #0, r2
loc_FFF6691B:
  ; XREF IN: 0xFFF66950(Code_Near_Jump)
  FFF6691B  FEC215            movu.b  [r2, r1], r5
  FFF6691E  7555FF            cmp     #-1, r5
  FFF66921  2031              beq.b   loc_FFF66952  ; XREF OUT: 0xFFF66952:loc_FFF66952
  FFF66923  EF54              mov.l   r5, r4
  FFF66925  FB32981E0000      mov.l   #byte_1E98, r3  ; XREF OUT: 0x00001E98:byte_1E98
  FFF6692B  75143C            mul     #3Ch, r4 ; '<'
  FFF6692E  FEC435            movu.b  [r4, r3], r5
  FFF66931  4765              cmp     r6, r5
  FFF66933  2119              bne.b   loc_FFF6694C  ; XREF OUT: 0xFFF6694C:loc_FFF6694C
  FFF66935  EF24              mov.l   r2, r4
  FFF66937  711301            add     #1, r1, r3
  FFF6693A  09                bra.s   loc_FFF66943  ; XREF OUT: 0xFFF66943:loc_FFF66943
loc_FFF6693B:
  ; XREF IN: 0xFFF66947(Code_Near_Jump)
  FFF6693B  FEC435            movu.b  [r4, r3], r5
  FFF6693E  FE0415            mov.b   r5, [r4, r1]
  FFF66941  6214              add     #1, r4
loc_FFF66943:
  ; XREF IN: 0xFFF6693A(Code_Near_Jump)
  FFF66943  5B44              movu.b  r4, r4
  FFF66945  6194              cmp     #9, r4
  FFF66947  29F4              blt.b   loc_FFF6693B  ; XREF OUT: 0xFFF6693B:loc_FFF6693B
  FFF66949  F8F4FF            mov.b   #-1, [r15]
loc_FFF6694C:
  ; XREF IN: 0xFFF66933(Code_Near_Jump)
  FFF6694C  6212              add     #1, r2
  FFF6694E  61A2              cmp     #0Ah, r2
  FFF66950  29CB              blt.b   loc_FFF6691B  ; XREF OUT: 0xFFF6691B:loc_FFF6691B
loc_FFF66952:
  ; XREF IN: 0xFFF66921(Code_Near_Jump)
  FFF66952  3F6601            rtsd    #4, r6-r6
