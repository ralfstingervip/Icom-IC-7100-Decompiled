; ============================================================================
; Function: sub_FFF05F65
; Address:  0xFFF05F65 - 0xFFF06025 (size=276 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF068D5 (sub_FFF067C5) [Code_Near_Call]
; Callees (15):
;   -> 0xFFFFC83B (sub_FFFFC83B) [Code_Near_Call]
;   -> 0xFFF42F41 (sub_FFF42F41) [Code_Near_Call]
;   -> 0xFFF3DC7E (sub_FFF3DC7E) [Code_Near_Call]
;   -> 0xFFF42F64 (sub_FFF42F64) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFF3DC89 (sub_FFF3DC89) [Code_Near_Call]
;   -> 0xFFF3DCB1 (sub_FFF3DCB1) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
;   -> 0xFFF40421 (sub_FFF40421) [Code_Near_Call]
;   -> 0xFFF3DC73 (sub_FFF3DC73) [Code_Near_Call]
;   -> 0xFFF3DBFB (sub_FFF3DBFB) [Code_Near_Call]
;   -> 0xFFF3DDF2 (sub_FFF3DDF2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9DC6E: 'RESETEXIT ERROR'
; ============================================================================

; --- Chunk 0xFFF05F65..0xFFF06025 ---
sub_FFF05F65:
  ; XREF IN: 0xFFF068D5(Code_Near_Call)
  FFF05F65  7100C0            add     #-40h, sp, sp
  FFF05F68  FB2269DCF9FF      mov.l   #unk_FFF9DC69, r2  ; XREF OUT: 0xFFF9DC69:unk_FFF9DC69
  FFF05F6E  EF01              mov.l   sp, r1
  FFF05F70  6653              mov.l   #5, r3
  FFF05F72  F9042400          mov.b   #0, 40h+var_1C[sp]
  FFF05F76  7F8F              smovf
  FFF05F78  FB226EDCF9FF      mov.l   #aResetexitError, r2; "RESETEXIT ERROR"  ; XREF OUT: 0xFFF9DC6E:aResetexitError
  FFF05F7E  710108            add     #40h+var_38, sp, r1
  FFF05F81  6653              mov.l   #5, r3
  FFF05F83  7F8F              smovf
  FFF05F85  FB2273DCF9FF      mov.l   #(aResetexitError+5), r2; "EXIT ERROR"  ; XREF OUT: 0xFFF9DC73
  FFF05F8B  710110            add     #40h+var_30, sp, r1
  FFF05F8E  6653              mov.l   #5, r3
  FFF05F90  7F8F              smovf
  FFF05F92  FB2278DCF9FF      mov.l   #(aResetexitError+0Ah), r2; "ERROR"  ; XREF OUT: 0xFFF9DC78
  FFF05F98  710118            add     #40h+var_28, sp, r1
  FFF05F9B  6653              mov.l   #5, r3
  FFF05F9D  7F8F              smovf
  FFF05F9F  6601              mov.l   #0, r1
  FFF05FA1  059A680F          bsr.a   sub_FFFFC83B  ; XREF OUT: 0xFFFFC83B:sub_FFFFC83B
  FFF05FA5  059CCF03          bsr.a   sub_FFF42F41  ; XREF OUT: 0xFFF42F41:sub_FFF42F41
  FFF05FA9  05D57C03          bsr.a   sub_FFF3DC7E  ; XREF OUT: 0xFFF3DC7E:sub_FFF3DC7E
  FFF05FAD  710E08            add     #40h+var_38, sp, r14
  FFF05FB0  E70E0B            mov.l   r14, 40h+var_14[sp]
  FFF05FB3  710E10            add     #40h+var_30, sp, r14
  FFF05FB6  E70E0C            mov.l   r14, 40h+var_10[sp]
  FFF05FB9  710E18            add     #40h+var_28, sp, r14
  FFF05FBC  E70E0D            mov.l   r14, 40h+var_C[sp]
  FFF05FBF  710E04            add     #40h+var_3C, sp, r14
  FFF05FC2  E70E0E            mov.l   r14, 40h+var_8[sp]
  FFF05FC5  A280              mov.l   sp, 40h+var_18[sp]
loc_FFF05FC7:
  ; XREF IN: 0xFFF05FE5(Code_Near_Jump), 0xFFF0608A(Code_Near_Jump)
  FFF05FC7  059DCF03          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF05FCB  710120            add     #40h+var_20, sp, r1
  FFF05FCE  0558620F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF05FD2  6101              cmp     #0, r1
  FFF05FD4  18                bne.s   loc_FFF05FDC  ; XREF OUT: 0xFFF05FDC:loc_FFF05FDC
  FFF05FD5  590120            movu.b  40h+var_20[sp], r1
  FFF05FD8  05B17C03          bsr.a   sub_FFF3DC89  ; XREF OUT: 0xFFF3DC89:sub_FFF3DC89
loc_FFF05FDC:
  ; XREF IN: 0xFFF05FD4(Code_Near_Jump)
  FFF05FDC  710120            add     #40h+var_20, sp, r1
  FFF05FDF  05D27C03          bsr.a   sub_FFF3DCB1  ; XREF OUT: 0xFFF3DCB1:sub_FFF3DCB1
  FFF05FE3  6101              cmp     #0, r1
  FFF05FE5  21E2              bne.b   loc_FFF05FC7  ; XREF OUT: 0xFFF05FC7:loc_FFF05FC7
  FFF05FE7  590120            movu.b  40h+var_20[sp], r1
  FFF05FEA  0596620F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF05FEE  6603              mov.l   #0, r3
  FFF05FF0  C7033C            mov.b   r3, 40h+var_4[sp]
  FFF05FF3  710401            add     #40h+var_3F, sp, r4
  FFF05FF6  2E0D              bra.b   loc_FFF06003  ; XREF OUT: 0xFFF06003:loc_FFF06003
loc_FFF05FF8:
  ; XREF IN: 0xFFF06007(Code_Near_Jump)
  FFF05FF8  FD3845            movu.b  [r4+], r5
  FFF05FFB  FE0305            mov.b   r5, [r3, sp]
  FFF05FFE  6213              add     #1, r3
  FFF06000  C7033C            mov.b   r3, 40h+var_4[sp]
loc_FFF06003:
  ; XREF IN: 0xFFF05FF6(Code_Near_Jump)
  FFF06003  5B33              movu.b  r3, r3
  FFF06005  6143              cmp     #4, r3
  FFF06007  29F1              blt.b   loc_FFF05FF8  ; XREF OUT: 0xFFF05FF8:loc_FFF05FF8
  FFF06009  ED0E0E            mov.l   40h+var_8[sp], r14
  FFF0600C  AA81              mov.l   40h+var_18[sp], r1
  FFF0600E  C10E20            mov.b   40h+var_20[sp], [r14]
  FFF06011  AA8A              mov.l   40h+var_14[sp], r2
  FFF06013  6653              mov.l   #5, r3
  FFF06015  05E65507          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF06019  6101              cmp     #0, r1
  FFF0601B  2127              bne.b   loc_FFF06042  ; XREF OUT: 0xFFF06042:loc_FFF06042
  FFF0601D  FB1AD007          mov.l   #7D0h, r1
  FFF06021  0513610F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
; --- Chunk 0xFFF06042..0xFFF06096 ---
loc_FFF06042:
  ; XREF IN: 0xFFF0601B(Code_Near_Jump)
  FFF06042  AA81              mov.l   40h+var_18[sp], r1
  FFF06044  AB02              mov.l   40h+var_10[sp], r2
  FFF06046  6653              mov.l   #5, r3
  FFF06048  05B35507          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0604C  6101              cmp     #0, r1
  FFF0604E  2130              bne.b   loc_FFF0607E  ; XREF OUT: 0xFFF0607E:loc_FFF0607E
  FFF06050  FB5E11C008        mov.l   #byte_8C011, r5  ; XREF OUT: 0x0008C011:byte_8C011
  FFF06055  F057              bset    #7, [r5].b
  FFF06057  7541D2            mov.l   #-2Eh, r1
  FFF0605A  05DA600F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF0605E  FB5E11C008        mov.l   #byte_8C011, r5  ; XREF OUT: 0x0008C011:byte_8C011
  FFF06063  7541C8            mov.l   #-38h, r1
  FFF06066  F05F              bclr    #7, [r5].b
  FFF06068  053AC4FF          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF0606C  05B5A303          bsr.a   sub_FFF40421  ; XREF OUT: 0xFFF40421:sub_FFF40421
  FFF06070  05037C03          bsr.a   sub_FFF3DC73  ; XREF OUT: 0xFFF3DC73:sub_FFF3DC73
  FFF06074  05877B03          bsr.a   sub_FFF3DBFB  ; XREF OUT: 0xFFF3DBFB:sub_FFF3DBFB
  FFF06078  057A7D03          bsr.a   sub_FFF3DDF2  ; XREF OUT: 0xFFF3DDF2:sub_FFF3DDF2
  FFF0607C  2E15              bra.b   loc_FFF06091  ; XREF OUT: 0xFFF06091:loc_FFF06091
loc_FFF0607E:
  ; XREF IN: 0xFFF0604E(Code_Near_Jump)
  FFF0607E  AA81              mov.l   40h+var_18[sp], r1
  FFF06080  AB0A              mov.l   40h+var_C[sp], r2
  FFF06082  6653              mov.l   #5, r3
  FFF06084  05775507          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF06088  6101              cmp     #0, r1
  FFF0608A  3B3DFF            bne.w   loc_FFF05FC7  ; XREF OUT: 0xFFF05FC7:loc_FFF05FC7
  FFF0608D  F9042401          mov.b   #1, 40h+var_1C[sp]
loc_FFF06091:
  ; XREF IN: 0xFFF0607C(Code_Near_Jump)
  FFF06091  590124            movu.b  40h+var_1C[sp], r1
  FFF06094  6710              rtsd    #10h
