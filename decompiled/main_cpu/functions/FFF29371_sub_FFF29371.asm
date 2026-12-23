; ============================================================================
; Function: sub_FFF29371
; Address:  0xFFF29371 - 0xFFF29417 (size=166 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF29288 (sub_FFF2927C) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF2935B (sub_FFF2935B) [Code_Near_Call]
;   -> 0xFFF29624 (sub_FFF29624) [Code_Near_Call]
;   -> 0xFFF29644 (sub_FFF29644) [Code_Near_Call]
;   -> 0xFFF2975F (sub_FFF2975F) [Code_Near_Call]
;   -> 0xFFF29901 (sub_FFF29901) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9C0E8: '\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t'
; ============================================================================

sub_FFF29371:
  ; XREF IN: 0xFFF29288(Code_Near_Call)
  FFF29371  6E68              pushm   r6-r8
  FFF29373  FB621AAF0000      mov.l   #byte_AF1A, r6  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29379  EC61              mov.l   [r6], r1
  FFF2937B  6637              mov.l   #3, r7
  FFF2937D  39DEFF            bsr.w   sub_FFF2935B  ; XREF OUT: 0xFFF2935B:sub_FFF2935B
  FFF29380  EF18              mov.l   r1, r8
  FFF29382  F466              btst    #6, [r6].b
  FFF29384  15                beq.s   loc_FFF29389  ; XREF OUT: 0xFFF29389:loc_FFF29389
  FFF29385  B06F              movu.b  1[r6], r7
  FFF29387  6867              shlr    #6, r7
loc_FFF29389:
  ; XREF IN: 0xFFF29384(Code_Near_Jump)
  FFF29389  EC61              mov.l   [r6], r1
  FFF2938B  399902            bsr.w   sub_FFF29624  ; XREF OUT: 0xFFF29624:sub_FFF29624
  FFF2938E  FB5278AF0000      mov.l   #byte_AF78, r5  ; XREF OUT: 0x0000AF78:byte_AF78
  FFF29394  C351              mov.b   r1, [r5]
  FFF29396  F56501            btst    #5, 1[r6].b
  FFF29399  FCDB52            scgeu.l r5
  FFF2939C  6040              sub     #4, sp
  FFF2939E  8085              mov.b   r5, 4+var_2[sp]
  FFF293A0  FB52E450F8FF      mov.l   #byte_FFF850E4, r5; BE32 data -> 0xFFF84B1C  ; XREF OUT: 0xFFF850E4:byte_FFF850E4
  FFF293A6  FE6151            mov.l   [r1, r5], r1
  FFF293A9  F461              btst    #1, [r6].b
  FFF293AB  FCD10201          scgeu.b 4+var_3[sp]
  FFF293AF  C308              mov.b   r8, 4+var_4[sp]
  FFF293B1  F56101            btst    #1, 1[r6].b
  FFF293B4  FCDB40            sceq.l  r4
  FFF293B7  F467              btst    #7, [r6].b
  FFF293B9  FCDB32            scgeu.l r3
  FFF293BC  FB226C060000      mov.l   #byte_66C, r2  ; XREF OUT: 0x0000066C:byte_66C
  FFF293C2  398202            bsr.w   sub_FFF29644  ; XREF OUT: 0xFFF29644:sub_FFF29644
  FFF293C5  FB521EAF0000      mov.l   #byte_AF1E, r5  ; XREF OUT: 0x0000AF1E:byte_AF1E
  FFF293CB  C351              mov.b   r1, [r5]
  FFF293CD  5865              movu.b  [r6], r5
  FFF293CF  F56101            btst    #1, 1[r6].b
  FFF293D2  FCDB40            sceq.l  r4
  FFF293D5  F467              btst    #7, [r6].b
  FFF293D7  FCDB32            scgeu.l r3
  FFF293DA  F466              btst    #6, [r6].b
  FFF293DC  FCDB22            scgeu.l r2
  FFF293DF  6DA5              shll    #1Ah, r5
  FFF293E1  6C42              shll    #4, r2
  FFF293E3  69C5              shlr    #1Ch, r5
  FFF293E5  4B52              add     r5, r2
  FFF293E7  FB12E8C0F9FF      mov.l   #asc_FFF9C0E8, r1; "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"  ; XREF OUT: 0xFFF9C0E8:asc_FFF9C0E8
  FFF293ED  5B22              movu.b  r2, r2
  FFF293EF  FEC215            movu.b  [r2, r1], r5
  FFF293F2  FB221051F8FF      mov.l   #byte_FFF85110, r2; BE32 data -> 0xFFF84B64  ; XREF OUT: 0xFFF85110:byte_FFF85110
  FFF293F8  FBF2F0060000      mov.l   #byte_6F0, r15  ; XREF OUT: 0x000006F0:byte_6F0
  FFF293FE  FE6521            mov.l   [r5, r2], r1
  FFF29401  800F              mov.b   r7, 4+var_3[sp]
  FFF29403  C308              mov.b   r8, 4+var_4[sp]
  FFF29405  EFF2              mov.l   r15, r2
  FFF29407  395803            bsr.w   sub_FFF2975F  ; XREF OUT: 0xFFF2975F:sub_FFF2975F
  FFF2940A  6240              add     #4, sp
  FFF2940C  FB12F0060000      mov.l   #byte_6F0, r1  ; XREF OUT: 0x000006F0:byte_6F0
  FFF29412  6F68              popm    r6-r8
  FFF29414  38ED04            bra.w   sub_FFF29901  ; XREF OUT: 0xFFF29901:sub_FFF29901
