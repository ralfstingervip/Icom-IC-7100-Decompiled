; ============================================================================
; Function: sub_FFF0B55D
; Address:  0xFFF0B55D - 0xFFF0B5AD (size=80 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF08C88 (sub_FFF08C88) [Code_Near_Call]
;   -> 0xFFF0B29E (sub_FFF0B29E) [Code_Near_Call]
;   -> 0xFFF0B3EB (sub_FFF0B3EB) [Code_Near_Call]
;   -> 0xFFF0B2CD (sub_FFF0B2CD) [Code_Near_Call]
; ============================================================================

sub_FFF0B55D:
  ; XREF IN: 0xFFF7DB48(Data_Offset)
  FFF0B55D  7EA6              push.l  r6
  FFF0B55F  EF16              mov.l   r1, r6
  FFF0B561  FB12C3890000      mov.l   #byte_89C3, r1  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B567  B09D              movu.b  3[r1], r5
  FFF0B569  FD2065            mov.b   r5, [r6+]
  FFF0B56C  B115              movu.b  4[r1], r5
  FFF0B56E  6231              add     #3, r1
  FFF0B570  FD2065            mov.b   r5, [r6+]
  FFF0B573  3915D7            bsr.w   sub_FFF08C88  ; XREF OUT: 0xFFF08C88:sub_FFF08C88
  FFF0B576  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF0B57C  6C21              shll    #2, r1
  FFF0B57E  4B14              add     r1, r4
  FFF0B580  B04D              movu.b  1[r4], r5
  FFF0B582  5842              movu.b  [r4], r2
  FFF0B584  B84B              movu.w  2[r4], r3
  FFF0B586  6105              cmp     #0, r5
  FFF0B588  200C              beq.b   loc_FFF0B594  ; XREF OUT: 0xFFF0B594:loc_FFF0B594
  FFF0B58A  6115              cmp     #1, r5
  FFF0B58C  200F              beq.b   loc_FFF0B59B  ; XREF OUT: 0xFFF0B59B:loc_FFF0B59B
  FFF0B58E  6125              cmp     #2, r5
  FFF0B590  2011              beq.b   loc_FFF0B5A1  ; XREF OUT: 0xFFF0B5A1:loc_FFF0B5A1
  FFF0B592  2E16              bra.b   loc_FFF0B5A8  ; XREF OUT: 0xFFF0B5A8:loc_FFF0B5A8
loc_FFF0B594:
  ; XREF IN: 0xFFF0B588(Code_Near_Jump)
  FFF0B594  EF61              mov.l   r6, r1
  FFF0B596  3908FD            bsr.w   sub_FFF0B29E  ; XREF OUT: 0xFFF0B29E:sub_FFF0B29E
  FFF0B599  2E0D              bra.b   loc_FFF0B5A6  ; XREF OUT: 0xFFF0B5A6:loc_FFF0B5A6
loc_FFF0B59B:
  ; XREF IN: 0xFFF0B58C(Code_Near_Jump)
  FFF0B59B  EF61              mov.l   r6, r1
  FFF0B59D  394EFE            bsr.w   sub_FFF0B3EB  ; XREF OUT: 0xFFF0B3EB:sub_FFF0B3EB
  FFF0B5A0  0E                bra.s   loc_FFF0B5A6  ; XREF OUT: 0xFFF0B5A6:loc_FFF0B5A6
loc_FFF0B5A1:
  ; XREF IN: 0xFFF0B590(Code_Near_Jump)
  FFF0B5A1  EF61              mov.l   r6, r1
  FFF0B5A3  392AFD            bsr.w   sub_FFF0B2CD  ; XREF OUT: 0xFFF0B2CD:sub_FFF0B2CD
loc_FFF0B5A6:
  ; XREF IN: 0xFFF0B599(Code_Near_Jump), 0xFFF0B5A0(Code_Near_Jump)
  FFF0B5A6  EF16              mov.l   r1, r6
loc_FFF0B5A8:
  ; XREF IN: 0xFFF0B592(Code_Near_Jump)
  FFF0B5A8  EF61              mov.l   r6, r1
  FFF0B5AA  3F6601            rtsd    #4, r6-r6
