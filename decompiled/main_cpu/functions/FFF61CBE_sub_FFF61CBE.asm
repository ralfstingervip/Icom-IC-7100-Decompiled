; ============================================================================
; Function: sub_FFF61CBE
; Address:  0xFFF61CBE - 0xFFF61D24 (size=102 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5E811 (sub_FFF5E7DB) [Code_Near_Call]
;   <- 0xFFF6498D (sub_FFF64968) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF61C7D (sub_FFF61C7D) [Code_Near_Call]
;   -> 0xFFF6462B (sub_FFF6462B) [Code_Near_Call]
;   -> 0xFFF64684 (sub_FFF64684) [Code_Near_Call]
;   -> 0xFFF61C24 (sub_FFF61C24) [Code_Near_Call]
; ============================================================================

sub_FFF61CBE:
  ; XREF IN: 0xFFF5E811(Code_Near_Call), 0xFFF6498D(Code_Near_Call)
  FFF61CBE  6E69              pushm   r6-r9
  FFF61CC0  6080              sub     #8, sp
  FFF61CC2  EF39              mov.l   r3, r9
  FFF61CC4  EF28              mov.l   r2, r8
  FFF61CC6  EF17              mov.l   r1, r7
  FFF61CC8  39B5FF            bsr.w   sub_FFF61C7D  ; XREF OUT: 0xFFF61C7D:sub_FFF61C7D
  FFF61CCB  711600            add     #0, r1, r6
  FFF61CCE  200F              beq.b   loc_FFF61CDD  ; XREF OUT: 0xFFF61CDD:loc_FFF61CDD
  FFF61CD0  72828900          add     #89h, r8, r2
  FFF61CD4  EF71              mov.l   r7, r1
  FFF61CD6  EF93              mov.l   r9, r3
  FFF61CD8  395329            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
  FFF61CDB  EF16              mov.l   r1, r6
loc_FFF61CDD:
  ; XREF IN: 0xFFF61CCE(Code_Near_Jump)
  FFF61CDD  C78601            mov.b   r6, 1[r8]
  FFF61CE0  6106              cmp     #0, r6
  FFF61CE2  201A              beq.b   loc_FFF61CFC  ; XREF OUT: 0xFFF61CFC:loc_FFF61CFC
  FFF61CE4  EF02              mov.l   sp, r2
  FFF61CE6  EF71              mov.l   r7, r1
  FFF61CE8  EF93              mov.l   r9, r3
  FFF61CEA  399A29            bsr.w   sub_FFF64684  ; XREF OUT: 0xFFF64684:sub_FFF64684
  FFF61CED  711600            add     #0, r1, r6
  FFF61CF0  200C              beq.b   loc_FFF61CFC  ; XREF OUT: 0xFFF61CFC:loc_FFF61CFC
  FFF61CF2  A80D              mov.l   8+var_4[sp], r5
  FFF61CF4  FD7895803E        divu    #3E80h, r5
  FFF61CF9  E78523            mov.l   r5, 8Ch[r8]
loc_FFF61CFC:
  ; XREF IN: 0xFFF61CE2(Code_Near_Jump), 0xFFF61CF0(Code_Near_Jump)
  FFF61CFC  6106              cmp     #0, r6
  FFF61CFE  2010              beq.b   loc_FFF61D0E  ; XREF OUT: 0xFFF61D0E:loc_FFF61D0E
  FFF61D00  718202            add     #2, r8, r2
  FFF61D03  EF71              mov.l   r7, r1
  FFF61D05  EF93              mov.l   r9, r3
  FFF61D07  391DFF            bsr.w   sub_FFF61C24  ; XREF OUT: 0xFFF61C24:sub_FFF61C24
  FFF61D0A  6101              cmp     #0, r1
  FFF61D0C  2110              bne.b   loc_FFF61D1C  ; XREF OUT: 0xFFF61D1C:loc_FFF61D1C
loc_FFF61D0E:
  ; XREF IN: 0xFFF61CFE(Code_Near_Jump)
  FFF61D0E  FB226CCEF9FF      mov.l   #(aM_5+9), r2; "         "  ; XREF OUT: 0xFFF9CE6C
  FFF61D14  718102            add     #2, r8, r1
  FFF61D17  754387            mov.l   #-79h, r3
  FFF61D1A  7F8F              smovf
loc_FFF61D1C:
  ; XREF IN: 0xFFF61D0C(Code_Near_Jump)
  FFF61D1C  F88401            mov.b   #1, [r8]
  FFF61D1F  EF61              mov.l   r6, r1
  FFF61D21  3F6906            rtsd    #18h, r6-r9
