; ============================================================================
; Function: sub_48C0
; Address:  0x000048C0 - 0x00004982 (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B0C (sub_4272) [Code_Near_Call]
; Callees (1):
;   -> 0x00005972 (sub_5972) [Code_Near_Call]
; ============================================================================

sub_48C0:
  ; XREF IN: 0x00004B0C(Code_Near_Call)
  000048C0  6A10E1D77320      btst    #2, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000048C6  587000B6          beq     locret_4980:16  ; XREF OUT: 0x00004980:locret_4980
  000048CA  6A18E1D77220      bclr    #2, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000048D0  6A10E1517360      btst    #6, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  000048D6  471C              beq     loc_48F4:8  ; XREF OUT: 0x000048F4:loc_48F4
  000048D8  6A10E1517760      bld     #6, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  000048DE  6A18E1416760      bst     #6, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  000048E4  6A08E1D7          mov.b   @0xFFFFE1D7:16, r0l  ; XREF OUT: 0xFFFFE1D7
  000048E8  C8C0              or.b    #0xC0, r0l
  000048EA  6A88E1D7          mov.b   r0l, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000048EE  6A18E1517260      bclr    #6, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
loc_48F4:
  ; XREF IN: 0x000048D6(Code_Near_Jump)
  000048F4  6A09E1D8          mov.b   @0xFFFFE1D8:16, r1l  ; XREF OUT: 0xFFFFE1D8
  000048F8  E910              and.b   #0x10, r1l
  000048FA  4618              bne     loc_4914:8  ; XREF OUT: 0x00004914:loc_4914
  000048FC  6A00E141          mov.b   @0xFFFFE141:16, r0h  ; XREF OUT: 0xFFFFE141
  00004900  6A10E1517700      bld     #0, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  00004906  7500              bxor    #0, r0h
  00004908  450A              bcs     loc_4914:8  ; XREF OUT: 0x00004914:loc_4914
  0000490A  6A10E1517710      bld     #1, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  00004910  7510              bxor    #1, r0h
  00004912  4406              bcc     loc_491A:8  ; XREF OUT: 0x0000491A:loc_491A
loc_4914:
  ; XREF IN: 0x000048FA(Code_Near_Jump), 0x00004908(Code_Near_Jump)
  00004914  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
loc_491A:
  ; XREF IN: 0x00004912(Code_Near_Jump)
  0000491A  0C99              mov.b   r1l, r1l
  0000491C  460E              bne     loc_492C:8  ; XREF OUT: 0x0000492C:loc_492C
  0000491E  6A10E1417720      bld     #2, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  00004924  6A10E1517520      bxor    #2, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  0000492A  441A              bcc     loc_4946:8  ; XREF OUT: 0x00004946:loc_4946
loc_492C:
  ; XREF IN: 0x0000491C(Code_Near_Jump)
  0000492C  6A10E1517720      bld     #2, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  00004932  6A18E1416720      bst     #2, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  00004938  1888              sub.b   r0l, r0l
  0000493A  6A10E1417720      bld     #2, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  00004940  6708              bst     #0, r0l
  00004942  5E005972          jsr     sub_5972:24  ; XREF OUT: 0x00005972:sub_5972
loc_4946:
  ; XREF IN: 0x0000492A(Code_Near_Jump)
  00004946  6A10E1517350      btst    #5, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  0000494C  4712              beq     loc_4960:8  ; XREF OUT: 0x00004960:loc_4960
  0000494E  6A18E1417050      bset    #5, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  00004954  6A18E1D77040      bset    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000495A  6A18E1517250      bclr    #5, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
loc_4960:
  ; XREF IN: 0x0000494C(Code_Near_Jump)
  00004960  6A10E1517340      btst    #4, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
  00004966  4712              beq     loc_497A:8  ; XREF OUT: 0x0000497A:loc_497A
  00004968  6A18E1417040      bset    #4, @0xFFFFE141:16  ; XREF OUT: 0xFFFFE141
  0000496E  6A18E1D77040      bset    #4, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004974  6A18E1517240      bclr    #4, @0xFFFFE151:16  ; XREF OUT: 0xFFFFE151
loc_497A:
  ; XREF IN: 0x00004966(Code_Near_Jump)
  0000497A  6A18E1D87240      bclr    #4, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
locret_4980:
  ; XREF IN: 0x000048C6(Code_Near_Jump)
  00004980  5470              rts
