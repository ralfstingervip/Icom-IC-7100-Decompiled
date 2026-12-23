; ============================================================================
; Function: sub_FFF61D24
; Address:  0xFFF61D24 - 0xFFF61D8C (size=104 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF33AD4 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF6B7E7 (sub_FFF6B7D4) [Code_Near_Call]
;   <- 0xFFF6B81E (sub_FFF6B7D4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9CE77: '      '
;   0xFFF9CE81: '          '
;   0xFFF9CE8C: '        '
; ============================================================================

sub_FFF61D24:
  ; XREF IN: 0xFFF33AD4(Code_Near_Call), 0xFFF6B7E7(Code_Near_Call), 0xFFF6B81E(Code_Near_Call)
  FFF61D24  6E67              pushm   r6-r7
  FFF61D26  FB226CCEF9FF      mov.l   #(aM_5+9), r2; "         "  ; XREF OUT: 0xFFF9CE6C
  FFF61D2C  66A3              mov.l   #0Ah, r3
  FFF61D2E  EF16              mov.l   r1, r6
  FFF61D30  05CB9801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D34  6617              mov.l   #1, r7
  FFF61D36  6101              cmp     #0, r1
  FFF61D38  214F              bne.b   loc_FFF61D87  ; XREF OUT: 0xFFF61D87:loc_FFF61D87
  FFF61D3A  FB2277CEF9FF      mov.l   #asc_FFF9CE77, r2; "      "  ; XREF OUT: 0xFFF9CE77:asc_FFF9CE77
  FFF61D40  71610B            add     #0Bh, r6, r1
  FFF61D43  6663              mov.l   #6, r3
  FFF61D45  05B69801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D49  6101              cmp     #0, r1
  FFF61D4B  213C              bne.b   loc_FFF61D87  ; XREF OUT: 0xFFF61D87:loc_FFF61D87
  FFF61D4D  FB227ECEF9FF      mov.l   #asc_FFF9CE7E, r2; "  "  ; XREF OUT: 0xFFF9CE7E:asc_FFF9CE7E
  FFF61D53  716112            add     #12h, r6, r1
  FFF61D56  6623              mov.l   #2, r3
  FFF61D58  05A39801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D5C  6101              cmp     #0, r1
  FFF61D5E  2129              bne.b   loc_FFF61D87  ; XREF OUT: 0xFFF61D87:loc_FFF61D87
  FFF61D60  FB2281CEF9FF      mov.l   #asc_FFF9CE81, r2; "          "  ; XREF OUT: 0xFFF9CE81:asc_FFF9CE81
  FFF61D66  716115            add     #15h, r6, r1
  FFF61D69  66A3              mov.l   #0Ah, r3
  FFF61D6B  05909801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D6F  6101              cmp     #0, r1
  FFF61D71  2116              bne.b   loc_FFF61D87  ; XREF OUT: 0xFFF61D87:loc_FFF61D87
  FFF61D73  FB228CCEF9FF      mov.l   #asc_FFF9CE8C, r2; "        "  ; XREF OUT: 0xFFF9CE8C:asc_FFF9CE8C
  FFF61D79  716120            add     #20h, r6, r1 ; ' '
  FFF61D7C  6683              mov.l   #8, r3
  FFF61D7E  057D9801          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61D82  6101              cmp     #0, r1
  FFF61D84  1B                bne.s   loc_FFF61D87  ; XREF OUT: 0xFFF61D87:loc_FFF61D87
  FFF61D85  6607              mov.l   #0, r7
loc_FFF61D87:
  ; XREF IN: 0xFFF61D38(Code_Near_Jump), 0xFFF61D4B(Code_Near_Jump), 0xFFF61D5E(Code_Near_Jump), 0xFFF61D71(Code_Near_Jump), 0xFFF61D84(Code_Near_Jump)
  FFF61D87  EF71              mov.l   r7, r1
  FFF61D89  3F6702            rtsd    #8, r6-r7
