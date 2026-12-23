; ============================================================================
; Function: sub_FFF0744C
; Address:  0xFFF0744C - 0xFFF0749A (size=78 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF07754 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF07768 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF09D54 (sub_FFF09D0F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF0E601 (sub_FFF0E601) [Code_Near_Call]
; ============================================================================

sub_FFF0744C:
  ; XREF IN: 0xFFF07754(Code_Near_Call), 0xFFF07768(Code_Near_Call), 0xFFF09D54(Code_Near_Call)
  FFF0744C  6E68              pushm   r6-r8
  FFF0744E  6040              sub     #4, sp
  FFF07450  F80401            mov.b   #1, 4+var_4[sp]
  FFF07453  6632              mov.l   #3, r2
  FFF07455  EF16              mov.l   r1, r6
  FFF07457  EFF8              mov.l   r15, r8
  FFF07459  057A3601          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0745D  6101              cmp     #0, r1
  FFF0745F  2036              beq.b   loc_FFF07495  ; XREF OUT: 0xFFF07495:loc_FFF07495
  FFF07461  FD3865            movu.b  [r6+], r5
  FFF07464  6105              cmp     #0, r5
  FFF07466  212F              bne.b   loc_FFF07495  ; XREF OUT: 0xFFF07495:loc_FFF07495
  FFF07468  EF61              mov.l   r6, r1
  FFF0746A  05013501          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF0746E  EF17              mov.l   r1, r7
  FFF07470  6601              mov.l   #0, r1
  FFF07472  058F7100          bsr.a   sub_FFF0E601  ; XREF OUT: 0xFFF0E601:sub_FFF0E601
  FFF07476  6604              mov.l   #0, r4
  FFF07478  FB62F685F8FF      mov.l   #unk_FFF885F6, r6  ; XREF OUT: 0xFFF885F6:unk_FFF885F6
loc_FFF0747E:
  ; XREF IN: 0xFFF0748A(Code_Near_Jump)
  FFF0747E  FD3965            movu.w  [r6+], r5
  FFF07481  4757              cmp     r5, r7
  FFF07483  11                beq.s   loc_FFF0748C  ; XREF OUT: 0xFFF0748C:loc_FFF0748C
  FFF07484  6214              add     #1, r4
  FFF07486  5B44              movu.b  r4, r4
  FFF07488  4714              cmp     r1, r4
  FFF0748A  2BF4              ble.b   loc_FFF0747E  ; XREF OUT: 0xFFF0747E:loc_FFF0747E
loc_FFF0748C:
  ; XREF IN: 0xFFF07483(Code_Near_Jump)
  FFF0748C  4714              cmp     r1, r4
  FFF0748E  2A07              bgt.b   loc_FFF07495  ; XREF OUT: 0xFFF07495:loc_FFF07495
  FFF07490  800C              mov.b   r4, 4+var_3[sp]
  FFF07492  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF07495:
  ; XREF IN: 0xFFF0745F(Code_Near_Jump), 0xFFF07466(Code_Near_Jump), 0xFFF0748E(Code_Near_Jump)
  FFF07495  D008              mov.w   4+var_4[sp], [r8]
  FFF07497  3F6804            rtsd    #10h, r6-r8
