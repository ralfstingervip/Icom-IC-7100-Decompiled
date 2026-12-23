; ============================================================================
; Function: sub_FFF2B301
; Address:  0xFFF2B301 - 0xFFF2B412 (size=273 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B41E (sub_FFF2B412) [Code_Near_Call]
;   <- 0xFFF2E545 (sub_FFF38DB3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
;   -> 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
;   -> 0xFFF4B230 (sub_FFF4B230) [Code_Near_Call]
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF2B301:
  ; XREF IN: 0xFFF2B41E(Code_Near_Call), 0xFFF2E545(Code_Near_Call)
  FFF2B301  6E69              pushm   r6-r9
  FFF2B303  5F16              movu.w  r1, r6
  FFF2B305  EF29              mov.l   r2, r9
  FFF2B307  058CE8FF          bsr.a   sub_FFF29B93  ; XREF OUT: 0xFFF29B93:sub_FFF29B93
  FFF2B30B  EF17              mov.l   r1, r7
  FFF2B30D  057DE8FF          bsr.a   sub_FFF29B8A  ; XREF OUT: 0xFFF29B8A:sub_FFF29B8A
  FFF2B311  FB421C1DF8FF      mov.l   #unk_FFF81D1C, r4  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2B317  FDC565            shll    #5, r6, r5
  FFF2B31A  4B54              add     r5, r4
  FFF2B31C  EC48              mov.l   [r4], r8
  FFF2B31E  6108              cmp     #0, r8
  FFF2B320  3AEF00            beq.w   loc_FFF2B40F  ; XREF OUT: 0xFFF2B40F:loc_FFF2B40F
  FFF2B323  76060001          cmp     #100h, r6
  FFF2B327  3AE800            beq.w   loc_FFF2B40F  ; XREF OUT: 0xFFF2B40F:loc_FFF2B40F
  FFF2B32A  6107              cmp     #0, r7
  FFF2B32C  2020              beq.b   loc_FFF2B34C  ; XREF OUT: 0xFFF2B34C:loc_FFF2B34C
  FFF2B32E  755679            cmp     #79h, r6 ; 'y'
  FFF2B331  3AD800            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
  FFF2B334  75567A            cmp     #7Ah, r6 ; 'z'
  FFF2B337  3AD200            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
  FFF2B33A  755681            cmp     #-7Fh, r6
  FFF2B33D  3AC600            beq.w   loc_FFF2B403  ; XREF OUT: 0xFFF2B403:loc_FFF2B403
  FFF2B340  755696            cmp     #-6Ah, r6
  FFF2B343  3AC600            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
  FFF2B346  7556BA            cmp     #-46h, r6
  FFF2B349  3AC000            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
loc_FFF2B34C:
  ; XREF IN: 0xFFF2B32C(Code_Near_Jump)
  FFF2B34C  6101              cmp     #0, r1
  FFF2B34E  200E              beq.b   loc_FFF2B35C  ; XREF OUT: 0xFFF2B35C:loc_FFF2B35C
  FFF2B350  755697            cmp     #-69h, r6
  FFF2B353  3AB600            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
  FFF2B356  755698            cmp     #-68h, r6
  FFF2B359  3AB000            beq.w   loc_FFF2B409  ; XREF OUT: 0xFFF2B409:loc_FFF2B409
loc_FFF2B35C:
  ; XREF IN: 0xFFF2B34E(Code_Near_Jump)
  FFF2B35C  7556C0            cmp     #-40h, r6
  FFF2B35F  3A9000            beq.w   loc_FFF2B3EF  ; XREF OUT: 0xFFF2B3EF:loc_FFF2B3EF
  FFF2B362  7556C1            cmp     #-3Fh, r6
  FFF2B365  2076              beq.b   loc_FFF2B3DB  ; XREF OUT: 0xFFF2B3DB:loc_FFF2B3DB
  FFF2B367  75562E            cmp     #2Eh, r6 ; '.'
  FFF2B36A  205F              beq.b   loc_FFF2B3C9  ; XREF OUT: 0xFFF2B3C9:loc_FFF2B3C9
  FFF2B36C  7556A8            cmp     #-58h, r6
  FFF2B36F  281D              bge.b   loc_FFF2B38C  ; XREF OUT: 0xFFF2B38C:loc_FFF2B38C
  FFF2B371  755612            cmp     #12h, r6
  FFF2B374  2128              bne.b   loc_FFF2B39C  ; XREF OUT: 0xFFF2B39C:loc_FFF2B39C
  FFF2B376  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2B37C  F55002            btst    #0, 2[r5].b
  FFF2B37F  201D              beq.b   loc_FFF2B39C  ; XREF OUT: 0xFFF2B39C:loc_FFF2B39C
  FFF2B381  F55703            btst    #7, 3[r5].b
  FFF2B384  2018              beq.b   loc_FFF2B39C  ; XREF OUT: 0xFFF2B39C:loc_FFF2B39C
  FFF2B386  F88402            mov.b   #2, [r8]
  FFF2B389  3F6904            rtsd    #10h, r6-r9
loc_FFF2B38C:
  ; XREF IN: 0xFFF2B36F(Code_Near_Jump)
  FFF2B38C  7556AB            cmp     #-55h, r6
  FFF2B38F  2A0D              bgt.b   loc_FFF2B39C  ; XREF OUT: 0xFFF2B39C:loc_FFF2B39C
  FFF2B391  B242              movu.b  8[r4], r2
  FFF2B393  EF81              mov.l   r8, r1
  FFF2B395  059BFE01          bsr.a   sub_FFF4B230  ; XREF OUT: 0xFFF4B230:sub_FFF4B230
  FFF2B399  3F6904            rtsd    #10h, r6-r9
loc_FFF2B39C:
  ; XREF IN: 0xFFF2B374(Code_Near_Jump), 0xFFF2B37F(Code_Near_Jump), 0xFFF2B384(Code_Near_Jump), 0xFFF2B38F(Code_Near_Jump)
  FFF2B39C  B145              movu.b  4[r4], r5
  FFF2B39E  EF81              mov.l   r8, r1
  FFF2B3A0  6115              cmp     #1, r5
  FFF2B3A2  200C              beq.b   loc_FFF2B3AE  ; XREF OUT: 0xFFF2B3AE:loc_FFF2B3AE
  FFF2B3A4  6125              cmp     #2, r5
  FFF2B3A6  200E              beq.b   loc_FFF2B3B4  ; XREF OUT: 0xFFF2B3B4:loc_FFF2B3B4
  FFF2B3A8  6145              cmp     #4, r5
  FFF2B3AA  2010              beq.b   loc_FFF2B3BA  ; XREF OUT: 0xFFF2B3BA:loc_FFF2B3BA
  FFF2B3AC  2E14              bra.b   loc_FFF2B3C0  ; XREF OUT: 0xFFF2B3C0:loc_FFF2B3C0
loc_FFF2B3AE:
  ; XREF IN: 0xFFF2B3A2(Code_Near_Jump)
  FFF2B3AE  C14108            mov.b   8[r4], [r1]
  FFF2B3B1  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3B4:
  ; XREF IN: 0xFFF2B3A6(Code_Near_Jump)
  FFF2B3B4  D14104            mov.w   8[r4], [r1]
  FFF2B3B7  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3BA:
  ; XREF IN: 0xFFF2B3AA(Code_Near_Jump)
  FFF2B3BA  E14102            mov.l   8[r4], [r1]
  FFF2B3BD  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3C0:
  ; XREF IN: 0xFFF2B3AC(Code_Near_Jump)
  FFF2B3C0  A8C2              mov.l   8[r4], r2
  FFF2B3C2  EF53              mov.l   r5, r3
  FFF2B3C4  7F8F              smovf
  FFF2B3C6  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3C9:
  ; XREF IN: 0xFFF2B36A(Code_Near_Jump)
  FFF2B3C9  5B99              movu.b  r9, r9
  FFF2B3CB  6109              cmp     #0, r9
  FFF2B3CD  2142              bne.b   loc_FFF2B40F  ; XREF OUT: 0xFFF2B40F:loc_FFF2B40F
  FFF2B3CF  FB4255D40000      mov.l   #byte_D455, r4  ; XREF OUT: 0x0000D455:byte_D455
  FFF2B3D5  C148B2            mov.b   0B2h[r4], [r8]
  FFF2B3D8  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3DB:
  ; XREF IN: 0xFFF2B365(Code_Near_Jump)
  FFF2B3DB  058EE7FF          bsr.a   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF2B3DF  6C11              shll    #1, r1
  FFF2B3E1  FB4256C9F9FF      mov.l   #unk_FFF9C956, r4  ; XREF OUT: 0xFFF9C956:unk_FFF9C956
  FFF2B3E7  FEC144            movu.b  [r1, r4], r4
  FFF2B3EA  C384              mov.b   r4, [r8]
  FFF2B3EC  3F6904            rtsd    #10h, r6-r9
loc_FFF2B3EF:
  ; XREF IN: 0xFFF2B35F(Code_Near_Jump)
  FFF2B3EF  057AE7FF          bsr.a   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF2B3F3  6C11              shll    #1, r1
  FFF2B3F5  FB4255C9F9FF      mov.l   #unk_FFF9C955, r4  ; XREF OUT: 0xFFF9C955:unk_FFF9C955
  FFF2B3FB  FEC145            movu.b  [r1, r4], r5
  FFF2B3FE  C385              mov.b   r5, [r8]
  FFF2B400  3F6904            rtsd    #10h, r6-r9
loc_FFF2B403:
  ; XREF IN: 0xFFF2B33D(Code_Near_Jump)
  FFF2B403  F8856C            mov.w   #6Ch, [r8] ; 'l'
  FFF2B406  3F6904            rtsd    #10h, r6-r9
loc_FFF2B409:
  ; XREF IN: 0xFFF2B331(Code_Near_Jump), 0xFFF2B337(Code_Near_Jump), 0xFFF2B343(Code_Near_Jump), 0xFFF2B349(Code_Near_Jump), 0xFFF2B353(Code_Near_Jump), 0xFFF2B359(Code_Near_Jump)
  FFF2B409  F88401            mov.b   #1, [r8]
  FFF2B40C  3F6904            rtsd    #10h, r6-r9
loc_FFF2B40F:
  ; XREF IN: 0xFFF2B320(Code_Near_Jump), 0xFFF2B327(Code_Near_Jump), 0xFFF2B3CD(Code_Near_Jump)
  FFF2B40F  3F6904            rtsd    #10h, r6-r9
