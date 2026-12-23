; ============================================================================
; Function: sub_FFF2C54B
; Address:  0xFFF2C54B - 0xFFF2C5E3 (size=152 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2BB6A (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2C54A (sub_FFF2C53B) [Code_Near_Jump]
;   <- 0xFFF2C62E (sub_FFF2C5E3) [Code_Near_Call]
;   <- 0xFFF2C6B4 (sub_FFF2C6C0) [Code_Near_Call]
;   <- 0xFFF2DAA6 (sub_FFF2DA5A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF2C54B:
  ; XREF IN: 0xFFF2BB6A(Code_Near_Call), 0xFFF2C62E(Code_Near_Call), 0xFFF2C6B4(Code_Near_Call), 0xFFF2DAA6(Code_Near_Call)
  FFF2C54B  5B11              movu.b  r1, r1
loc_FFF2C54D:
  ; XREF IN: 0xFFF2C54A(Code_Near_Jump)
  FFF2C54D  6E6B              pushm   r6-r11
  FFF2C54F  6040              sub     #4, sp
  FFF2C551  EF19              mov.l   r1, r9
  FFF2C553  664B              mov.l   #4, r11
  FFF2C555  660A              mov.l   #0, r10
  FFF2C557  FB62FC080000      mov.l   #byte_8FC, r6  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2C55D  F802C4C10000      mov.l   #byte_C1C4, 1Ch+var_1C[sp]  ; XREF OUT: 0x0000C1C4:byte_C1C4
loc_FFF2C563:
  ; XREF IN: 0xFFF2C5DE(Code_Near_Jump)
  FFF2C563  5B99              movu.b  r9, r9
  FFF2C565  75591E            cmp     #1Eh, r9
  FFF2C568  2908              blt.b   loc_FFF2C570  ; XREF OUT: 0xFFF2C570:loc_FFF2C570
  FFF2C56A  F869FFFF          mov.w   #-1, [r6]
  FFF2C56E  2E67              bra.b   loc_FFF2C5D5  ; XREF OUT: 0xFFF2C5D5:loc_FFF2C5D5
loc_FFF2C570:
  ; XREF IN: 0xFFF2C568(Code_Near_Jump)
  FFF2C570  FDC197            shll    #1, r9, r7
  FFF2C573  6C27              shll    #2, r7
  FFF2C575  FBF2C0C10000      mov.l   #byte_C1C0, r15  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF2C57B  4B7F              add     r7, r15
  FFF2C57D  ECF2              mov.l   [r15], r2
  FFF2C57F  FB8204090000      mov.l   #byte_904, r8  ; XREF OUT: 0x00000904:byte_904
  FFF2C585  D369              mov.w   r9, [r6]
  FFF2C587  4BA8              add     r10, r8
  FFF2C589  6102              cmp     #0, r2
  FFF2C58B  202E              beq.b   loc_FFF2C5B9  ; XREF OUT: 0xFFF2C5B9:loc_FFF2C5B9
  FFF2C58D  6040              sub     #4, sp
  FFF2C58F  6614              mov.l   #1, r4
  FFF2C591  F80401            mov.b   #1, 20h+var_20[sp]
  FFF2C594  EF43              mov.l   r4, r3
  FFF2C596  EF81              mov.l   r8, r1
  FFF2C598  05068BFF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF2C59C  ED0E01            mov.l   20h+var_1C[sp], r14
  FFF2C59F  F9840B2D          mov.b   #2Dh, 0Bh[r8] ; '-'
  FFF2C5A3  4B7E              add     r7, r14
  FFF2C5A5  ECE2              mov.l   [r14], r2
  FFF2C5A7  6614              mov.l   #1, r4
  FFF2C5A9  F80401            mov.b   #1, 20h+var_20[sp]
  FFF2C5AC  71810C            add     #0Ch, r8, r1
  FFF2C5AF  EF43              mov.l   r4, r3
  FFF2C5B1  05ED8AFF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF2C5B5  6240              add     #4, sp
  FFF2C5B7  2E10              bra.b   loc_FFF2C5C7  ; XREF OUT: 0xFFF2C5C7:loc_FFF2C5C7
loc_FFF2C5B9:
  ; XREF IN: 0xFFF2C58B(Code_Near_Jump)
  FFF2C5B9  EF81              mov.l   r8, r1
  FFF2C5BB  754317            mov.l   #17h, r3
  FFF2C5BE  754220            mov.l   #20h, r2 ; ' '
  FFF2C5C1  7F88              sstr.b
  FFF2C5C3  F9840B2D          mov.b   #2Dh, 0Bh[r8] ; '-'
loc_FFF2C5C7:
  ; XREF IN: 0xFFF2C5B7(Code_Near_Jump)
  FFF2C5C7  6644              mov.l   #4, r4
  FFF2C5C9  754320            mov.l   #20h, r3 ; ' '
  FFF2C5CC  754217            mov.l   #17h, r2
  FFF2C5CF  EF81              mov.l   r8, r1
  FFF2C5D1  0582BAFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF2C5D5:
  ; XREF IN: 0xFFF2C56E(Code_Near_Jump)
  FFF2C5D5  6219              add     #1, r9
  FFF2C5D7  6226              add     #2, r6
  FFF2C5D9  71AA17            add     #17h, r10, r10
  FFF2C5DC  601B              sub     #1, r11
  FFF2C5DE  2185              bne.b   loc_FFF2C563  ; XREF OUT: 0xFFF2C563:loc_FFF2C563
  FFF2C5E0  3F6B07            rtsd    #1Ch, r6-r11
