; ============================================================================
; Function: sub_FFF084DF
; Address:  0xFFF084DF - 0xFFF0855F (size=128 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073EA (sub_FFF073EA) [Code_Near_Call]
; ============================================================================

sub_FFF084DF:
  ; XREF IN: 0xFFF7D7E4(Data_Offset)
  FFF084DF  FB228334F4FF      mov.l   #sub_FFF43483, r2  ; XREF OUT: 0xFFF43483:sub_FFF43483
  FFF084E5  5B11              movu.b  r1, r1
  FFF084E7  2E40              bra.b   loc_FFF08527  ; XREF OUT: 0xFFF08527:loc_FFF08527
loc_FFF084E9:
  ; XREF IN: 0xFFF7D814(Data_Offset)
  FFF084E9  FB220735F4FF      mov.l   #sub_FFF43507, r2  ; XREF OUT: 0xFFF43507:sub_FFF43507
  FFF084EF  5B11              movu.b  r1, r1
  FFF084F1  2E36              bra.b   loc_FFF08527  ; XREF OUT: 0xFFF08527:loc_FFF08527
loc_FFF084F3:
  ; XREF IN: 0xFFF7D824(Data_Offset)
  FFF084F3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF084F9  EF14              mov.l   r1, r4
  FFF084FB  6621              mov.l   #2, r1
  FFF084FD  F457              btst    #7, [r5].b
  FFF084FF  210C              bne.b   loc_FFF0850B  ; XREF OUT: 0xFFF0850B:loc_FFF0850B
  FFF08501  FB22CD34F4FF      mov.l   #sub_FFF434CD, r2  ; XREF OUT: 0xFFF434CD:sub_FFF434CD
  FFF08507  5B41              movu.b  r4, r1
  FFF08509  2E1E              bra.b   loc_FFF08527  ; XREF OUT: 0xFFF08527:loc_FFF08527
loc_FFF0850B:
  ; XREF IN: 0xFFF084FF(Code_Near_Jump)
  FFF0850B  02                rts
loc_FFF0850C:
  ; XREF IN: 0xFFF7D834(Data_Offset)
  FFF0850C  FB22B634F4FF      mov.l   #sub_FFF434B6, r2  ; XREF OUT: 0xFFF434B6:sub_FFF434B6
  FFF08512  5B11              movu.b  r1, r1
  FFF08514  2E13              bra.b   loc_FFF08527  ; XREF OUT: 0xFFF08527:loc_FFF08527
loc_FFF08516:
  ; XREF IN: 0xFFF7D844(Data_Offset)
  FFF08516  FB224235F4FF      mov.l   #sub_FFF43542, r2  ; XREF OUT: 0xFFF43542:sub_FFF43542
  FFF0851C  5B11              movu.b  r1, r1
  FFF0851E  09                bra.s   loc_FFF08527  ; XREF OUT: 0xFFF08527:loc_FFF08527
loc_FFF0851F:
  ; XREF IN: 0xFFF7D854(Data_Offset)
  FFF0851F  FB22A434F4FF      mov.l   #sub_FFF434A4, r2  ; XREF OUT: 0xFFF434A4:sub_FFF434A4
  FFF08525  5B11              movu.b  r1, r1
loc_FFF08527:
  ; XREF IN: 0xFFF084E7(Code_Near_Jump), 0xFFF084F1(Code_Near_Jump), 0xFFF08509(Code_Near_Jump), 0xFFF08514(Code_Near_Jump), 0xFFF0851E(Code_Near_Jump)
  FFF08527  6E67              pushm   r6-r7
  FFF08529  6080              sub     #8, sp
  FFF0852B  EF13              mov.l   r1, r3
  FFF0852D  EF27              mov.l   r2, r7
  FFF0852F  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF08535  EF01              mov.l   sp, r1
  FFF08537  5B33              movu.b  r3, r3
  FFF08539  3923EE            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF0853C  EF01              mov.l   sp, r1
  FFF0853E  710F04            add     #10h+var_C, sp, r15
  FFF08541  39A9EE            bsr.w   sub_FFF073EA  ; XREF OUT: 0xFFF073EA:sub_FFF073EA
  FFF08544  B105              movu.b  10h+var_C[sp], r5
  FFF08546  6626              mov.l   #2, r6
  FFF08548  6105              cmp     #0, r5
  FFF0854A  2110              bne.b   loc_FFF0855A  ; XREF OUT: 0xFFF0855A:loc_FFF0855A
  FFF0854C  B109              movu.b  10h+var_B[sp], r1
  FFF0854E  6606              mov.l   #0, r6
  FFF08550  7F17              jsr     r7
  FFF08552  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08558  F054              bset    #4, [r5].b
loc_FFF0855A:
  ; XREF IN: 0xFFF0854A(Code_Near_Jump)
  FFF0855A  EF61              mov.l   r6, r1
  FFF0855C  3F6704            rtsd    #10h, r6-r7
