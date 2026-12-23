; ============================================================================
; Function: sub_FFF08D70
; Address:  0xFFF08D70 - 0xFFF08DD6 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF099CB (sub_FFF09993) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
;   -> 0xFFF3D0C2 (sub_FFF3D0C2) [Code_Near_Call]
; ============================================================================

sub_FFF08D70:
  ; XREF IN: 0xFFF099CB(Code_Near_Call)
  FFF08D70  6E68              pushm   r6-r8
  FFF08D72  6080              sub     #8, sp
  FFF08D74  5F38              movu.w  r3, r8
  FFF08D76  FB628072F8FF      mov.l   #unk_FFF87280, r6  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF08D7C  FDC585            shll    #5, r8, r5
  FFF08D7F  712FFE            add     #-2, r2, r15
  FFF08D82  5B14              movu.b  r1, r4
  FFF08D84  4B56              add     r5, r6
  FFF08D86  6617              mov.l   #1, r7
  FFF08D88  FB22C8890000      mov.l   #byte_89C8, r2  ; XREF OUT: 0x000089C8:byte_89C8
  FFF08D8E  5BFF              movu.b  r15, r15
  FFF08D90  6104              cmp     #0, r4
  FFF08D92  16                beq.s   loc_FFF08D98  ; XREF OUT: 0xFFF08D98:loc_FFF08D98
  FFF08D93  6114              cmp     #1, r4
  FFF08D95  10                beq.s   loc_FFF08D9D  ; XREF OUT: 0xFFF08D9D:loc_FFF08D9D
  FFF08D96  2E3B              bra.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
loc_FFF08D98:
  ; XREF IN: 0xFFF08D92(Code_Near_Jump)
  FFF08D98  611F              cmp     #1, r15
  FFF08D9A  2A37              bgt.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
  FFF08D9C  0D                bra.s   loc_FFF08DA1  ; XREF OUT: 0xFFF08DA1:loc_FFF08DA1
loc_FFF08D9D:
  ; XREF IN: 0xFFF08D95(Code_Near_Jump)
  FFF08D9D  612F              cmp     #2, r15
  FFF08D9F  2A32              bgt.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
loc_FFF08DA1:
  ; XREF IN: 0xFFF08D9C(Code_Near_Jump)
  FFF08DA1  EF01              mov.l   sp, r1
  FFF08DA3  EFF3              mov.l   r15, r3
  FFF08DA5  39B7E5            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF08DA8  EF01              mov.l   sp, r1
  FFF08DAA  710F04            add     #8+var_4, sp, r15
  FFF08DAD  393DE6            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF08DB0  B105              movu.b  8+var_4[sp], r5
  FFF08DB2  6105              cmp     #0, r5
  FFF08DB4  211D              bne.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
  FFF08DB6  B10A              movu.b  8+var_3[sp], r2
  FFF08DB8  B464              movu.b  10h[r6], r4
  FFF08DBA  45620C            cmp     0Ch[r6], r2
  FFF08DBD  2914              blt.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
  FFF08DBF  4742              cmp     r4, r2
  FFF08DC1  2A10              bgt.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
  FFF08DC3  EC65              mov.l   [r6], r5
  FFF08DC5  5B81              movu.b  r8, r1
  FFF08DC7  C352              mov.b   r2, [r5]
  FFF08DC9  05F94203          bsr.a   sub_FFF3D0C2  ; XREF OUT: 0xFFF3D0C2:sub_FFF3D0C2
  FFF08DCD  6607              mov.l   #0, r7
  FFF08DCF  2E02              bra.b   loc_FFF08DD1  ; XREF OUT: 0xFFF08DD1:loc_FFF08DD1
loc_FFF08DD1:
  ; XREF IN: 0xFFF08D96(Code_Near_Jump), 0xFFF08D9A(Code_Near_Jump), 0xFFF08D9F(Code_Near_Jump), 0xFFF08DB4(Code_Near_Jump), 0xFFF08DBD(Code_Near_Jump), 0xFFF08DC1(Code_Near_Jump), 0xFFF08DCF(Code_Near_Jump)
  FFF08DD1  EF71              mov.l   r7, r1
  FFF08DD3  3F6805            rtsd    #14h, r6-r8
