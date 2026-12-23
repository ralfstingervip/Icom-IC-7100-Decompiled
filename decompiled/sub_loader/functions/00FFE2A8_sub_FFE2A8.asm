; ============================================================================
; Function: sub_FFE2A8
; Address:  0x00FFE2A8 - 0x00FFE388 (size=224 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE16A (SubLoader_Entry) [Code_Near_Call]
; Callees (4):
;   -> 0x00FFE4AA (sub_FFE4AA) [Code_Near_Call]
;   -> 0x00FFE216 (sub_FFE216) [Code_Near_Call]
;   -> 0x00FFE288 (sub_FFE288) [Code_Near_Call]
;   -> 0x00FFE388 (sub_FFE388) [Code_Near_Call]
; ============================================================================

sub_FFE2A8:
  ; XREF IN: 0x00FFE16A(Code_Near_Call)
  00FFE2A8  01206DF4          stm.l   er4-er6, @-sp
  00FFE2AC  0F84              mov.l   er0, er4
  00FFE2AE  6800              mov.b   @er0, r0h
  00FFE2B0  4616              bne     loc_FFE2C8:8  ; XREF OUT: 0x00FFE2C8:loc_FFE2C8
  00FFE2B2  7A2100000105      cmp.l   #0x105, er1
  00FFE2B8  586000C6          bne     loc_FFE382:16  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE2BC  0FC0              mov.l   er4, er0
  00FFE2BE  5EFFE4AA          jsr     sub_FFE4AA:24  ; XREF OUT: 0x00FFE4AA:sub_FFE4AA
  00FFE2C2  0C88              mov.b   r0l, r0l
  00FFE2C4  4766              beq     loc_FFE32C:8  ; XREF OUT: 0x00FFE32C:loc_FFE32C
  00FFE2C6  4034              bra     loc_FFE2FC:8  ; XREF OUT: 0x00FFE2FC:loc_FFE2FC
loc_FFE2C8:
  ; XREF IN: 0x00FFE2B0(Code_Near_Jump)
  00FFE2C8  A001              cmp.b   #1, r0h
  00FFE2CA  463E              bne     loc_FFE30A:8  ; XREF OUT: 0x00FFE30A:loc_FFE30A
  00FFE2CC  7A2100000004      cmp.l   #4, er1
  00FFE2D2  586000AC          bne     loc_FFE382:16  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE2D6  1966              sub.w   r6, r6
  00FFE2D8  1A80              sub.l   er0, er0
  00FFE2DA  7A0500018000      mov.l   #0x18000, er5
loc_FFE2E0:
  ; XREF IN: 0x00FFE2E8(Code_Near_Jump)
  00FFE2E0  6C09              mov.b   @er0+, r1l
  00FFE2E2  1751              extu.w  r1
  00FFE2E4  0916              add.w   r1, r6
  00FFE2E6  1B75              dec.l   #1, er5
  00FFE2E8  46F6              bne     loc_FFE2E0:8  ; XREF OUT: 0x00FFE2E0:loc_FFE2E0
  00FFE2EA  6E410001          mov.b   @(1:16,er4), r1h
  00FFE2EE  1899              sub.b   r1l, r1l
  00FFE2F0  6E480002          mov.b   @(2:16,er4), r0l
  00FFE2F4  1750              extu.w  r0
  00FFE2F6  0901              add.w   r0, r1
  00FFE2F8  1D61              cmp.w   r6, r1
  00FFE2FA  4730              beq     loc_FFE32C:8  ; XREF OUT: 0x00FFE32C:loc_FFE32C
loc_FFE2FC:
  ; XREF IN: 0x00FFE2C6(Code_Near_Jump)
  00FFE2FC  F8FA              mov.b   #0xFA, r0l
  00FFE2FE  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE302  5EFFE288          jsr     sub_FFE288:24  ; XREF OUT: 0x00FFE288:sub_FFE288
  00FFE306  5AFFE382          jmp     loc_FFE382:24  ; XREF OUT: 0x00FFE382:loc_FFE382
loc_FFE30A:
  ; XREF IN: 0x00FFE2CA(Code_Near_Jump)
  00FFE30A  A008              cmp.b   #8, r0h
  00FFE30C  4622              bne     loc_FFE330:8  ; XREF OUT: 0x00FFE330:loc_FFE330
  00FFE30E  7A2100000105      cmp.l   #0x105, er1
  00FFE314  5860006A          bne     loc_FFE382:16  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE318  0FC0              mov.l   er4, er0
  00FFE31A  01006F710010      mov.l   @(arg_0:16,sp), er1
  00FFE320  5EFFE388          jsr     sub_FFE388:24  ; XREF OUT: 0x00FFE388:sub_FFE388
  00FFE324  0C88              mov.b   r0l, r0l
  00FFE326  4704              beq     loc_FFE32C:8  ; XREF OUT: 0x00FFE32C:loc_FFE32C
  00FFE328  F8FA              mov.b   #0xFA, r0l
  00FFE32A  4052              bra     loc_FFE37E:8  ; XREF OUT: 0x00FFE37E:loc_FFE37E
loc_FFE32C:
  ; XREF IN: 0x00FFE2C4(Code_Near_Jump), 0x00FFE2FA(Code_Near_Jump), 0x00FFE326(Code_Near_Jump)
  00FFE32C  F8FB              mov.b   #0xFB, r0l
  00FFE32E  404E              bra     loc_FFE37E:8  ; XREF OUT: 0x00FFE37E:loc_FFE37E
loc_FFE330:
  ; XREF IN: 0x00FFE30C(Code_Near_Jump)
  00FFE330  A00F              cmp.b   #0xF, r0h
  00FFE332  464E              bne     loc_FFE382:8  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE334  7A2100000003      cmp.l   #3, er1
  00FFE33A  4646              bne     loc_FFE382:8  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE33C  6E490001          mov.b   @(1:16,er4), r1l
  00FFE340  A901              cmp.b   #1, r1l
  00FFE342  461C              bne     loc_FFE360:8  ; XREF OUT: 0x00FFE360:loc_FFE360
  00FFE344  F845              mov.b   #0x45, r0l ; 'E'
  00FFE346  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE34A  F858              mov.b   #0x58, r0l ; 'X'
  00FFE34C  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE350  F849              mov.b   #0x49, r0l ; 'I'
  00FFE352  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE356  F854              mov.b   #0x54, r0l ; 'T'
  00FFE358  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE35C  F820              mov.b   #0x20, r0l ; ' '
  00FFE35E  401E              bra     loc_FFE37E:8  ; XREF OUT: 0x00FFE37E:loc_FFE37E
loc_FFE360:
  ; XREF IN: 0x00FFE342(Code_Near_Jump)
  00FFE360  0C99              mov.b   r1l, r1l
  00FFE362  461E              bne     loc_FFE382:8  ; XREF OUT: 0x00FFE382:loc_FFE382
  00FFE364  F852              mov.b   #0x52, r0l ; 'R'
  00FFE366  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE36A  F845              mov.b   #0x45, r0l ; 'E'
  00FFE36C  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE370  F853              mov.b   #0x53, r0l ; 'S'
  00FFE372  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE376  F845              mov.b   #0x45, r0l ; 'E'
  00FFE378  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
  00FFE37C  F854              mov.b   #0x54, r0l ; 'T'
loc_FFE37E:
  ; XREF IN: 0x00FFE32A(Code_Near_Jump), 0x00FFE32E(Code_Near_Jump), 0x00FFE35E(Code_Near_Jump)
  00FFE37E  5EFFE216          jsr     sub_FFE216:24  ; XREF OUT: 0x00FFE216:sub_FFE216
loc_FFE382:
  ; XREF IN: 0x00FFE2B8(Code_Near_Jump), 0x00FFE2D2(Code_Near_Jump), 0x00FFE306(Code_Near_Jump), 0x00FFE314(Code_Near_Jump), 0x00FFE332(Code_Near_Jump), 0x00FFE33A(Code_Near_Jump), 0x00FFE362(Code_Near_Jump)
  00FFE382  01206D76          ldm.l   @sp+, er4-er6
  00FFE386  5470              rts
