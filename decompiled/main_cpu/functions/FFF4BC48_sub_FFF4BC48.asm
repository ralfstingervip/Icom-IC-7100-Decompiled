; ============================================================================
; Function: sub_FFF4BC48
; Address:  0xFFF4BC48 - 0xFFF4BD36 (size=238 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B4BF (sub_FFF3B4A0) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF58E39 (sub_FFF58E39) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
;   -> 0xFFF4BD9F (sub_FFF4BD9F) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4BD5F (sub_FFF4BD5F) [Code_Near_Call]
;   -> 0xFFF4BDD6 (sub_FFF4BDD6) [Code_Near_Call]
;   -> 0xFFF4BE64 (sub_FFF4BE64) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD0C: '                    @'
; ============================================================================

sub_FFF4BC48:
  ; XREF IN: 0xFFF3B4BF(Code_Near_Call)
  FFF4BC48  6E6A              pushm   r6-r10
  FFF4BC4A  6080              sub     #8, sp
  FFF4BC4C  FB72FA390000      mov.l   #byte_39FA, r7  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BC52  597596            movu.b  96h[r7], r5
  FFF4BC55  FBA2883A0000      mov.l   #byte_3A88, r10  ; XREF OUT: 0x00003A88:byte_3A88
  FFF4BC5B  76258F00          and     #8Fh, r5
  FFF4BC5F  F9A903FFFF        mov.w   #-1, 6[r10]
  FFF4BC64  C77596            mov.b   r5, 96h[r7]
  FFF4BC67  5815              movu.b  [r1], r5
  FFF4BC69  EF29              mov.l   r2, r9
  FFF4BC6B  EF16              mov.l   r1, r6
  FFF4BC6D  6618              mov.l   #1, r8
  FFF4BC6F  6135              cmp     #3, r5
  FFF4BC71  202E              beq.b   loc_FFF4BC9F  ; XREF OUT: 0xFFF4BC9F:loc_FFF4BC9F
  FFF4BC73  B869              movu.w  2[r6], r1
  FFF4BC75  05C4D100          bsr.a   sub_FFF58E39  ; XREF OUT: 0xFFF58E39:sub_FFF58E39
  FFF4BC79  D7A103            mov.w   r1, 6[r10]
  FFF4BC7C  7701FFFF00        cmp     #0FFFFh, r1
  FFF4BC81  2043              beq.b   loc_FFF4BCC4  ; XREF OUT: 0xFFF4BCC4:loc_FFF4BCC4
  FFF4BC83  B869              movu.w  2[r6], r1
  FFF4BC85  05E0D000          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF4BC89  6101              cmp     #0, r1
  FFF4BC8B  16                beq.s   loc_FFF4BC91  ; XREF OUT: 0xFFF4BC91:loc_FFF4BC91
  FFF4BC8C  F17696            bset    #6, 96h[r7].b
  FFF4BC8F  6628              mov.l   #2, r8
loc_FFF4BC91:
  ; XREF IN: 0xFFF4BC8B(Code_Near_Jump)
  FFF4BC91  390E01            bsr.w   sub_FFF4BD9F  ; XREF OUT: 0xFFF4BD9F:sub_FFF4BD9F
  FFF4BC94  6111              cmp     #1, r1
  FFF4BC96  2B2E              ble.b   loc_FFF4BCC4  ; XREF OUT: 0xFFF4BCC4:loc_FFF4BCC4
  FFF4BC98  F17596            bset    #5, 96h[r7].b
  FFF4BC9B  4B18              add     r1, r8
  FFF4BC9D  2E27              bra.b   loc_FFF4BCC4  ; XREF OUT: 0xFFF4BCC4:loc_FFF4BCC4
loc_FFF4BC9F:
  ; XREF IN: 0xFFF4BC71(Code_Near_Jump)
  FFF4BC9F  F17496            bset    #4, 96h[r7].b
  FFF4BCA2  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4BCA8  EF01              mov.l   sp, r1
  FFF4BCAA  05C3BE00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4BCAE  FB220CCDF9FF      mov.l   #unk_FFF9CD0C, r2  ; XREF OUT: 0xFFF9CD0C:unk_FFF9CD0C
  FFF4BCB4  EF01              mov.l   sp, r1
  FFF4BCB6  6683              mov.l   #8, r3
  FFF4BCB8  0543F902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4BCBC  6101              cmp     #0, r1
  FFF4BCBE  16                beq.s   loc_FFF4BCC4  ; XREF OUT: 0xFFF4BCC4:loc_FFF4BCC4
  FFF4BCBF  F17696            bset    #6, 96h[r7].b
  FFF4BCC2  6628              mov.l   #2, r8
loc_FFF4BCC4:
  ; XREF IN: 0xFFF4BC81(Code_Near_Jump), 0xFFF4BC96(Code_Near_Jump), 0xFFF4BC9D(Code_Near_Jump), 0xFFF4BCBE(Code_Near_Jump)
  FFF4BCC4  F8A500            mov.w   #0, [r10]
  FFF4BCC7  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4BCCD  EF01              mov.l   sp, r1
  FFF4BCCF  059EBE00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4BCD3  FB220CCDF9FF      mov.l   #unk_FFF9CD0C, r2  ; XREF OUT: 0xFFF9CD0C:unk_FFF9CD0C
  FFF4BCD9  EF01              mov.l   sp, r1
  FFF4BCDB  6683              mov.l   #8, r3
  FFF4BCDD  051EF902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4BCE1  6101              cmp     #0, r1
  FFF4BCE3  10                beq.s   loc_FFF4BCEB  ; XREF OUT: 0xFFF4BCEB:loc_FFF4BCEB
  FFF4BCE4  F57696            btst    #6, 96h[r7].b
  FFF4BCE7  14                beq.s   loc_FFF4BCEB  ; XREF OUT: 0xFFF4BCEB:loc_FFF4BCEB
  FFF4BCE8  F8A501            mov.w   #1, [r10]
loc_FFF4BCEB:
  ; XREF IN: 0xFFF4BCE3(Code_Near_Jump), 0xFFF4BCE7(Code_Near_Jump)
  FFF4BCEB  B18D              movu.b  8+var_1[sp], r5
  FFF4BCED  755547            cmp     #47h, r5 ; 'G'
  FFF4BCF0  2032              beq.b   loc_FFF4BD22  ; XREF OUT: 0xFFF4BD22:loc_FFF4BD22
  FFF4BCF2  5895              movu.b  [r9], r5
  FFF4BCF4  6135              cmp     #3, r5
  FFF4BCF6  202C              beq.b   loc_FFF4BD22  ; XREF OUT: 0xFFF4BD22:loc_FFF4BD22
  FFF4BCF8  5DA403            movu.w  6[r10], r4
  FFF4BCFB  7704FFFF00        cmp     #0FFFFh, r4
  FFF4BD00  2022              beq.b   loc_FFF4BD22  ; XREF OUT: 0xFFF4BD22:loc_FFF4BD22
  FFF4BD02  5D9101            movu.w  2[r9], r1
  FFF4BD05  EF46              mov.l   r4, r6
  FFF4BD07  0532D100          bsr.a   sub_FFF58E39  ; XREF OUT: 0xFFF58E39:sub_FFF58E39
  FFF4BD0B  4716              cmp     r1, r6
  FFF4BD0D  2115              bne.b   loc_FFF4BD22  ; XREF OUT: 0xFFF4BD22:loc_FFF4BD22
  FFF4BD0F  5D9601            movu.w  2[r9], r6
  FFF4BD12  6226              add     #2, r6
  FFF4BD14  5F61              movu.w  r6, r1
  FFF4BD16  394900            bsr.w   sub_FFF4BD5F  ; XREF OUT: 0xFFF4BD5F:sub_FFF4BD5F
  FFF4BD19  6101              cmp     #0, r1
  FFF4BD1B  1C                bne.s   loc_FFF4BD1F  ; XREF OUT: 0xFFF4BD1F:loc_FFF4BD1F
  FFF4BD1C  D3A6              mov.w   r6, [r10]
  FFF4BD1E  0C                bra.s   loc_FFF4BD22  ; XREF OUT: 0xFFF4BD22:loc_FFF4BD22
loc_FFF4BD1F:
  ; XREF IN: 0xFFF4BD1B(Code_Near_Jump)
  FFF4BD1F  F8A500            mov.w   #0, [r10]
loc_FFF4BD22:
  ; XREF IN: 0xFFF4BCF0(Code_Near_Jump), 0xFFF4BCF6(Code_Near_Jump), 0xFFF4BD00(Code_Near_Jump), 0xFFF4BD0D(Code_Near_Jump), 0xFFF4BD1E(Code_Near_Jump)
  FFF4BD22  5CA2              movu.w  [r10], r2
  FFF4BD24  D7A801            mov.w   r8, 2[r10]
  FFF4BD27  FB12FE390000      mov.l   #byte_39FE, r1  ; XREF OUT: 0x000039FE:byte_39FE
  FFF4BD2D  39A900            bsr.w   sub_FFF4BDD6  ; XREF OUT: 0xFFF4BDD6:sub_FFF4BDD6
  FFF4BD30  393401            bsr.w   sub_FFF4BE64  ; XREF OUT: 0xFFF4BE64:sub_FFF4BE64
  FFF4BD33  3F6A07            rtsd    #1Ch, r6-r10
