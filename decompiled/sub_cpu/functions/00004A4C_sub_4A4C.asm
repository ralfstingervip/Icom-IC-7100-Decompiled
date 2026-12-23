; ============================================================================
; Function: sub_4A4C
; Address:  0x00004A4C - 0x00004AF0 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B18 (sub_4272) [Code_Near_Call]
; ============================================================================

sub_4A4C:
  ; XREF IN: 0x00004B18(Code_Near_Call)
  00004A4C  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A4E  7708              bld     #0, r0l
  00004A50  6A18E1956700      bst     #0, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A56  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A58  7718              bld     #1, r0l
  00004A5A  6A18E1956710      bst     #1, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A60  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A62  7728              bld     #2, r0l
  00004A64  6A18E1956720      bst     #2, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A6A  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A6C  7738              bld     #3, r0l
  00004A6E  6A18E1956730      bst     #3, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A74  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A76  7748              bld     #4, r0l
  00004A78  6A18E1956740      bst     #4, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A7E  28E5              mov.b   @0xFFFFFFE5:8, r0l  ; XREF OUT: 0xFFFFFFE5
  00004A80  7758              bld     #5, r0l
  00004A82  6A18E1956750      bst     #5, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A88  6A10E1D87350      btst    #5, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
  00004A8E  4618              bne     loc_4AA8:8  ; XREF OUT: 0x00004AA8:loc_4AA8
  00004A90  6A00E173          mov.b   @0xFFFFE173:16, r0h  ; XREF OUT: 0xFFFFE173
  00004A94  7700              bld     #0, r0h
  00004A96  6A10E1957500      bxor    #0, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004A9C  450A              bcs     loc_4AA8:8  ; XREF OUT: 0x00004AA8:loc_4AA8
  00004A9E  7710              bld     #1, r0h
  00004AA0  6A10E1957510      bxor    #1, @0xFFFFE195:16  ; XREF OUT: 0xFFFFE195
  00004AA6  4412              bcc     loc_4ABA:8  ; XREF OUT: 0x00004ABA:loc_4ABA
loc_4AA8:
  ; XREF IN: 0x00004A8E(Code_Near_Jump), 0x00004A9C(Code_Near_Jump)
  00004AA8  6A18E1D87250      bclr    #5, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
  00004AAE  6A18E1417040      bset    #4, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  00004AB4  6A18E1D77040      bset    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
loc_4ABA:
  ; XREF IN: 0x00004AA6(Code_Near_Jump)
  00004ABA  6A08E195          mov.b   @0xFFFFE195:16, r0l  ; XREF OUT: 0xFFFFE195
  00004ABE  7708              bld     #0, r0l
  00004AC0  6A18E1736700      bst     #0, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004AC6  7718              bld     #1, r0l
  00004AC8  6A18E1736710      bst     #1, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004ACE  7728              bld     #2, r0l
  00004AD0  6A18E1736720      bst     #2, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004AD6  7738              bld     #3, r0l
  00004AD8  6A18E1736730      bst     #3, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004ADE  7748              bld     #4, r0l
  00004AE0  6A18E1736740      bst     #4, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004AE6  7758              bld     #5, r0l
  00004AE8  6A18E1736750      bst     #5, @0xFFFFE173:16  ; XREF OUT: 0xFFFFE173
  00004AEE  5470              rts
