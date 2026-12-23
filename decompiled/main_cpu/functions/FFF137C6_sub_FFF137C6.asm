; ============================================================================
; Function: sub_FFF137C6
; Address:  0xFFF137C6 - 0xFFF13837 (size=113 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06535 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF1B820 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
;   -> 0xFFF13669 (sub_FFF13669) [Code_Near_Call]
; ============================================================================

sub_FFF137C6:
  ; XREF IN: 0xFFF06535(Code_Near_Call), 0xFFF1B820(Code_Near_Call)
  FFF137C6  7EA6              push.l  r6
  FFF137C8  6040              sub     #4, sp
  FFF137CA  FBF270040000      mov.l   #byte_470, r15  ; XREF OUT: 0x00000470:byte_470
  FFF137D0  58F5              movu.b  [r15], r5
  FFF137D2  F9F40130          mov.b   #30h, 1[r15] ; '0'
  FFF137D6  7625F000          and     #0F0h, r5
  FFF137DA  C3F5              mov.b   r5, [r15]
  FFF137DC  F9F9013030        mov.w   #3030h, 2[r15]
  FFF137E1  FB12010000E0      mov.l   #-1FFFFFFFh, r1
  FFF137E7  395000            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF137EA  FB42868D0000      mov.l   #byte_8D86, r4  ; XREF OUT: 0x00008D86:byte_8D86
  FFF137F0  F84401            mov.b   #1, [r4]
  FFF137F3  6626              mov.l   #2, r6
loc_FFF137F5:
  ; XREF IN: 0xFFF137FA(Code_Near_Jump)
  FFF137F5  3974FE            bsr.w   sub_FFF13669  ; XREF OUT: 0xFFF13669:sub_FFF13669
  FFF137F8  6016              sub     #1, r6
  FFF137FA  21FB              bne.b   loc_FFF137F5  ; XREF OUT: 0xFFF137F5:loc_FFF137F5
  FFF137FC  754612            mov.l   #12h, r6
loc_FFF137FF:
  ; XREF IN: 0xFFF13832(Code_Near_Jump)
  FFF137FF  396AFE            bsr.w   sub_FFF13669  ; XREF OUT: 0xFFF13669:sub_FFF13669
  FFF13802  E301              mov.l   r1, 4+var_4[sp]
  FFF13804  5803              movu.b  4+var_4[sp], r3
  FFF13806  6843              shlr    #4, r3
  FFF13808  5B33              movu.b  r3, r3
  FFF1380A  EF32              mov.l   r3, r2
  FFF1380C  755310            cmp     #10h, r3
  FFF1380F  280E              bge.b   loc_FFF1381D  ; XREF OUT: 0xFFF1381D:loc_FFF1381D
  FFF13811  FB422C040000      mov.l   #byte_42C, r4  ; XREF OUT: 0x0000042C:byte_42C
  FFF13817  6C23              shll    #2, r3
  FFF13819  4B34              add     r3, r4
  FFF1381B  E341              mov.l   r1, [r4]
loc_FFF1381D:
  ; XREF IN: 0xFFF1380F(Code_Near_Jump)
  FFF1381D  61F2              cmp     #0Fh, r2
  FFF1381F  210D              bne.b   loc_FFF1382C  ; XREF OUT: 0xFFF1382C:loc_FFF1382C
  FFF13821  FBF270040000      mov.l   #byte_470, r15  ; XREF OUT: 0x00000470:byte_470
  FFF13827  E00F              mov.l   4+var_4[sp], [r15]
  FFF13829  3F6602            rtsd    #8, r6-r6
loc_FFF1382C:
  ; XREF IN: 0xFFF1381F(Code_Near_Jump)
  FFF1382C  6016              sub     #1, r6
  FFF1382E  5B66              movu.b  r6, r6
  FFF13830  6106              cmp     #0, r6
  FFF13832  21CD              bne.b   loc_FFF137FF  ; XREF OUT: 0xFFF137FF:loc_FFF137FF
  FFF13834  3F6602            rtsd    #8, r6-r6
