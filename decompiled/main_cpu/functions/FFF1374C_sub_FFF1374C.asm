; ============================================================================
; Function: sub_FFF1374C
; Address:  0xFFF1374C - 0xFFF137C6 (size=122 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06531 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF1B81C (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
;   -> 0xFFF13669 (sub_FFF13669) [Code_Near_Call]
; ============================================================================

sub_FFF1374C:
  ; XREF IN: 0xFFF06531(Code_Near_Call), 0xFFF1B81C(Code_Near_Call)
  FFF1374C  7EA6              push.l  r6
  FFF1374E  6040              sub     #4, sp
  FFF13750  FBF26C040000      mov.l   #byte_46C, r15  ; XREF OUT: 0x0000046C:byte_46C
  FFF13756  58F5              movu.b  [r15], r5
  FFF13758  F9F40130          mov.b   #30h, 1[r15] ; '0'
  FFF1375C  7625F000          and     #0F0h, r5
  FFF13760  C3F5              mov.b   r5, [r15]
  FFF13762  F9F9013030        mov.w   #3030h, 2[r15]
  FFF13767  FB12000000E0      mov.l   #-20000000h, r1
  FFF1376D  39CA00            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF13770  FBF2868D0000      mov.l   #byte_8D86, r15  ; XREF OUT: 0x00008D86:byte_8D86
  FFF13776  F8F401            mov.b   #1, [r15]
  FFF13779  6626              mov.l   #2, r6
loc_FFF1377B:
  ; XREF IN: 0xFFF13780(Code_Near_Jump)
  FFF1377B  39EEFE            bsr.w   sub_FFF13669  ; XREF OUT: 0xFFF13669:sub_FFF13669
  FFF1377E  6016              sub     #1, r6
  FFF13780  21FB              bne.b   loc_FFF1377B  ; XREF OUT: 0xFFF1377B:loc_FFF1377B
  FFF13782  754612            mov.l   #12h, r6
loc_FFF13785:
  ; XREF IN: 0xFFF137C1(Code_Near_Jump)
  FFF13785  39E4FE            bsr.w   sub_FFF13669  ; XREF OUT: 0xFFF13669:sub_FFF13669
  FFF13788  E301              mov.l   r1, 4+var_4[sp]
  FFF1378A  5803              movu.b  4+var_4[sp], r3
  FFF1378C  6843              shlr    #4, r3
  FFF1378E  5B33              movu.b  r3, r3
  FFF13790  EF32              mov.l   r3, r2
  FFF13792  755310            cmp     #10h, r3
  FFF13795  280E              bge.b   loc_FFF137A3  ; XREF OUT: 0xFFF137A3:loc_FFF137A3
  FFF13797  FB422C040000      mov.l   #byte_42C, r4  ; XREF OUT: 0x0000042C:byte_42C
  FFF1379D  6C23              shll    #2, r3
  FFF1379F  4B34              add     r3, r4
  FFF137A1  E341              mov.l   r1, [r4]
loc_FFF137A3:
  ; XREF IN: 0xFFF13795(Code_Near_Jump)
  FFF137A3  61F2              cmp     #0Fh, r2
  FFF137A5  2116              bne.b   loc_FFF137BB  ; XREF OUT: 0xFFF137BB:loc_FFF137BB
  FFF137A7  FBF2868D0000      mov.l   #byte_8D86, r15  ; XREF OUT: 0x00008D86:byte_8D86
  FFF137AD  F8F402            mov.b   #2, [r15]
  FFF137B0  FBF26C040000      mov.l   #byte_46C, r15  ; XREF OUT: 0x0000046C:byte_46C
  FFF137B6  E00F              mov.l   4+var_4[sp], [r15]
  FFF137B8  3F6602            rtsd    #8, r6-r6
loc_FFF137BB:
  ; XREF IN: 0xFFF137A5(Code_Near_Jump)
  FFF137BB  6016              sub     #1, r6
  FFF137BD  5B66              movu.b  r6, r6
  FFF137BF  6106              cmp     #0, r6
  FFF137C1  21C4              bne.b   loc_FFF13785  ; XREF OUT: 0xFFF13785:loc_FFF13785
  FFF137C3  3F6602            rtsd    #8, r6-r6
