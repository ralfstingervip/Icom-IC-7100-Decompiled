; ============================================================================
; Function: sub_FFF25502
; Address:  0xFFF25502 - 0xFFF25585 (size=131 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF25589 (sub_FFF25585) [Code_Near_Call]
;   <- 0xFFF2770F (sub_FFF276EB) [Code_Near_Call]
;   <- 0xFFF2783F (sub_FFF27798) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
; ============================================================================

sub_FFF25502:
  ; XREF IN: 0xFFF25589(Code_Near_Call), 0xFFF2770F(Code_Near_Call), 0xFFF2783F(Code_Near_Call)
  FFF25502  6E68              pushm   r6-r8
  FFF25504  6040              sub     #4, sp
  FFF25506  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF2550C  F457              btst    #7, [r5].b
  FFF2550E  FCDB52            scgeu.l r5
  FFF25511  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF25517  EF56              mov.l   r5, r6
  FFF25519  5A45B105          movu.b  5B1h[r4], r5
  FFF2551D  EFF8              mov.l   r15, r8
  FFF2551F  6105              cmp     #0, r5
  FFF25521  FCDB50            sceq.l  r5
  FFF25524  EF57              mov.l   r5, r7
  FFF25526  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2552C  F55732            btst    #7, 32h[r5].b
  FFF2552F  200C              beq.b   loc_FFF2553B  ; XREF OUT: 0xFFF2553B:loc_FFF2553B
  FFF25531  05A51801          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF25535  6101              cmp     #0, r1
  FFF25537  1C                bne.s   loc_FFF2553B  ; XREF OUT: 0xFFF2553B:loc_FFF2553B
  FFF25538  6615              mov.l   #1, r5
  FFF2553A  0B                bra.s   loc_FFF2553D  ; XREF OUT: 0xFFF2553D:loc_FFF2553D
loc_FFF2553B:
  ; XREF IN: 0xFFF2552F(Code_Near_Jump), 0xFFF25537(Code_Near_Jump)
  FFF2553B  6605              mov.l   #0, r5
loc_FFF2553D:
  ; XREF IN: 0xFFF2553A(Code_Near_Jump)
  FFF2553D  F80400            mov.b   #0, 4+var_4[sp]
  FFF25540  6105              cmp     #0, r5
  FFF25542  210F              bne.b   loc_FFF25551  ; XREF OUT: 0xFFF25551:loc_FFF25551
  FFF25544  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2554A  6616              mov.l   #1, r6
  FFF2554C  F457              btst    #7, [r5].b
  FFF2554E  13                beq.s   loc_FFF25551  ; XREF OUT: 0xFFF25551:loc_FFF25551
  FFF2554F  6607              mov.l   #0, r7
loc_FFF25551:
  ; XREF IN: 0xFFF25542(Code_Near_Jump), 0xFFF2554E(Code_Near_Jump)
  FFF25551  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25557  594549            movu.b  49h[r4], r5
  FFF2555A  7C06              btst    #0, r6
  FFF2555C  FCE002            bmgeu   #0, [sp].b
  FFF2555F  6865              shlr    #6, r5
  FFF25561  5B55              movu.b  r5, r5
  FFF25563  7C06              btst    #0, r6
  FFF25565  FCE402            bmgeu   #1, [sp].b
  FFF25568  6603              mov.l   #0, r3
  FFF2556A  6125              cmp     #2, r5
  FFF2556C  1B                bne.s   loc_FFF2556F  ; XREF OUT: 0xFFF2556F:loc_FFF2556F
  FFF2556D  EF73              mov.l   r7, r3
loc_FFF2556F:
  ; XREF IN: 0xFFF2556C(Code_Near_Jump)
  FFF2556F  7C03              btst    #0, r3
  FFF25571  FCE802            bmgeu   #2, [sp].b
  FFF25574  6604              mov.l   #0, r4
  FFF25576  6115              cmp     #1, r5
  FFF25578  1B                bne.s   loc_FFF2557B  ; XREF OUT: 0xFFF2557B:loc_FFF2557B
  FFF25579  EF74              mov.l   r7, r4
loc_FFF2557B:
  ; XREF IN: 0xFFF25578(Code_Near_Jump)
  FFF2557B  7C04              btst    #0, r4
  FFF2557D  FCEC02            bmgeu   #3, [sp].b
  FFF25580  C008              mov.b   4+var_4[sp], [r8]
  FFF25582  3F6804            rtsd    #10h, r6-r8
