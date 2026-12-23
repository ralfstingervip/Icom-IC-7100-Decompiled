; ============================================================================
; Function: sub_FFF101CE
; Address:  0xFFF101CE - 0xFFF10269 (size=155 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6FB (sub_FFF0F487) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF3AFB1 (sub_FFF3AFB1) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF101CE:
  ; XREF IN: 0xFFF0F6FB(Code_Near_Call)
  FFF101CE  6E67              pushm   r6-r7
  FFF101D0  66E1              mov.l   #0Eh, r1
  FFF101D2  39E40B            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF101D5  39E40B            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF101D8  39160C            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF101DB  6101              cmp     #0, r1
  FFF101DD  3A8900            beq.w   loc_FFF10266  ; XREF OUT: 0xFFF10266:loc_FFF10266
  FFF101E0  05551B00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF101E4  6101              cmp     #0, r1
  FFF101E6  2179              bne.b   loc_FFF1025F  ; XREF OUT: 0xFFF1025F:loc_FFF1025F
  FFF101E8  05F5D400          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF101EC  FB7277C10000      mov.l   #byte_C177, r7  ; XREF OUT: 0x0000C177:byte_C177
  FFF101F2  4B17              add     r1, r7
  FFF101F4  FBF220D90000      mov.l   #byte_D920, r15  ; XREF OUT: 0x0000D920:byte_D920
  FFF101FA  5871              movu.b  [r7], r1
  FFF101FC  58F6              movu.b  [r15], r6
  FFF101FE  05B3AD02          bsr.a   sub_FFF3AFB1  ; XREF OUT: 0xFFF3AFB1:sub_FFF3AFB1
  FFF10202  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10208  F457              btst    #7, [r5].b
  FFF1020A  FCDB52            scgeu.l r5
  FFF1020D  4716              cmp     r1, r6
  FFF1020F  2019              beq.b   loc_FFF10228  ; XREF OUT: 0xFFF10228:loc_FFF10228
  FFF10211  6105              cmp     #0, r5
  FFF10213  1A                bne.s   loc_FFF1021D  ; XREF OUT: 0xFFF1021D:loc_FFF1021D
  FFF10214  66A5              mov.l   #0Ah, r5
  FFF10216  6106              cmp     #0, r6
  FFF10218  210C              bne.b   loc_FFF10224  ; XREF OUT: 0xFFF10224:loc_FFF10224
  FFF1021A  6685              mov.l   #8, r5
  FFF1021C  08                bra.s   loc_FFF10224  ; XREF OUT: 0xFFF10224:loc_FFF10224
loc_FFF1021D:
  ; XREF IN: 0xFFF10213(Code_Near_Jump)
  FFF1021D  6695              mov.l   #9, r5
  FFF1021F  6106              cmp     #0, r6
  FFF10221  1B                bne.s   loc_FFF10224  ; XREF OUT: 0xFFF10224:loc_FFF10224
  FFF10222  6605              mov.l   #0, r5
loc_FFF10224:
  ; XREF IN: 0xFFF10218(Code_Near_Jump), 0xFFF1021C(Code_Near_Jump), 0xFFF10221(Code_Near_Jump)
  FFF10224  C375              mov.b   r5, [r7]
  FFF10226  2E22              bra.b   loc_FFF10248  ; XREF OUT: 0xFFF10248:loc_FFF10248
loc_FFF10228:
  ; XREF IN: 0xFFF1020F(Code_Near_Jump)
  FFF10228  6040              sub     #4, sp
  FFF1022A  C305              mov.b   r5, 4+var_4[sp]
  FFF1022C  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF10232  5854              movu.b  [r5], r4
  FFF10234  EF71              mov.l   r7, r1
  FFF10236  66A3              mov.l   #0Ah, r3
  FFF10238  6602              mov.l   #0, r2
  FFF1023A  3951FC            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF1023D  6240              add     #4, sp
  FFF1023F  6101              cmp     #0, r1
  FFF10241  1F                bne.s   loc_FFF10248  ; XREF OUT: 0xFFF10248:loc_FFF10248
  FFF10242  39A3F1            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF10245  3F6702            rtsd    #8, r6-r7
loc_FFF10248:
  ; XREF IN: 0xFFF10226(Code_Near_Jump), 0xFFF10241(Code_Near_Jump)
  FFF10248  5871              movu.b  [r7], r1
  FFF1024A  0567AD02          bsr.a   sub_FFF3AFB1  ; XREF OUT: 0xFFF3AFB1:sub_FFF3AFB1
  FFF1024E  FBF220D90000      mov.l   #byte_D920, r15  ; XREF OUT: 0x0000D920:byte_D920
  FFF10254  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1025A  C3F1              mov.b   r1, [r15]
  FFF1025C  F054              bset    #4, [r5].b
  FFF1025E  08                bra.s   loc_FFF10266  ; XREF OUT: 0xFFF10266:loc_FFF10266
loc_FFF1025F:
  ; XREF IN: 0xFFF101E6(Code_Near_Jump)
  FFF1025F  05DC1700          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10263  3F6702            rtsd    #8, r6-r7
loc_FFF10266:
  ; XREF IN: 0xFFF101DD(Code_Near_Jump), 0xFFF1025E(Code_Near_Jump)
  FFF10266  3F6702            rtsd    #8, r6-r7
