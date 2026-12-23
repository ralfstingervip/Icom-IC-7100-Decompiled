; ============================================================================
; Function: sub_FFF34D00
; Address:  0xFFF34D00 - 0xFFF34D4C (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34D67 (sub_FFF34ECA) [Code_Near_Call]
;   <- 0xFFF34E9B (sub_FFF34DB4) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF34CF1 (sub_FFF34CF1) [Code_Near_Call]
;   -> 0xFFF34C79 (sub_FFF34C79) [Code_Near_Call]
;   -> 0xFFF356CA (sub_FFF356CA) [Code_Near_Call]
; ============================================================================

sub_FFF34D00:
  ; XREF IN: 0xFFF34D67(Code_Near_Call), 0xFFF34E9B(Code_Near_Call)
  FFF34D00  6E68              pushm   r6-r8
  FFF34D02  5B16              movu.b  r1, r6
  FFF34D04  EF28              mov.l   r2, r8
  FFF34D06  0550ED00          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF34D0A  39E7FF            bsr.w   sub_FFF34CF1  ; XREF OUT: 0xFFF34CF1:sub_FFF34CF1
  FFF34D0D  6607              mov.l   #0, r7
  FFF34D0F  6101              cmp     #0, r1
  FFF34D11  2034              beq.b   loc_FFF34D45  ; XREF OUT: 0xFFF34D45:loc_FFF34D45
  FFF34D13  3966FF            bsr.w   sub_FFF34C79  ; XREF OUT: 0xFFF34C79:sub_FFF34C79
  FFF34D16  5C13              movu.w  [r1], r3
  FFF34D18  B81C              movu.w  2[r1], r4
  FFF34D1A  B892              movu.w  4[r1], r2
  FFF34D1C  755655            cmp     #55h, r6 ; 'U'
  FFF34D1F  2814              bge.b   loc_FFF34D33  ; XREF OUT: 0xFFF34D33:loc_FFF34D33
  FFF34D21  7165D6            add     #-2Ah, r6, r5
  FFF34D24  FF0443            sub     r4, r3, r4
  FFF34D27  5B55              movu.b  r5, r5
  FFF34D29  4F54              mul     r5, r4
  FFF34D2B  FD74942B          divu    #2Bh, r4 ; '+'
  FFF34D2F  FF0643            sub     r4, r3, r6
  FFF34D32  0B                bra.s   loc_FFF34D35  ; XREF OUT: 0xFFF34D35:loc_FFF34D35
loc_FFF34D33:
  ; XREF IN: 0xFFF34D1F(Code_Near_Jump)
  FFF34D33  EF46              mov.l   r4, r6
loc_FFF34D35:
  ; XREF IN: 0xFFF34D32(Code_Near_Jump)
  FFF34D35  5B88              movu.b  r8, r8
  FFF34D37  6108              cmp     #0, r8
  FFF34D39  13                beq.s   loc_FFF34D3C  ; XREF OUT: 0xFFF34D3C:loc_FFF34D3C
  FFF34D3A  4B26              add     r2, r6
loc_FFF34D3C:
  ; XREF IN: 0xFFF34D39(Code_Near_Jump)
  FFF34D3C  398E09            bsr.w   sub_FFF356CA  ; XREF OUT: 0xFFF356CA:sub_FFF356CA
  FFF34D3F  5F65              movu.w  r6, r5
  FFF34D41  4751              cmp     r5, r1
  FFF34D43  2A04              bgt.b   loc_FFF34D47  ; XREF OUT: 0xFFF34D47:loc_FFF34D47
loc_FFF34D45:
  ; XREF IN: 0xFFF34D11(Code_Near_Jump)
  FFF34D45  6617              mov.l   #1, r7
loc_FFF34D47:
  ; XREF IN: 0xFFF34D43(Code_Near_Jump)
  FFF34D47  EF71              mov.l   r7, r1
  FFF34D49  3F6803            rtsd    #0Ch, r6-r8
