; ============================================================================
; Function: sub_FFF5FB2F
; Address:  0xFFF5FB2F - 0xFFF5FC35 (size=262 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43084 (sub_FFF43084) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF00614 (sub_FFF00614) [Code_Near_Call]
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF5F90E (sub_FFF5F90E) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
;   -> 0xFFF5F974 (sub_FFF5F974) [Code_Near_Call]
;   -> 0xFFF00641 (sub_FFF00641) [Code_Near_Call]
; ============================================================================

sub_FFF5FB2F:
  ; XREF IN: 0xFFF43084(Code_Near_Call)
  FFF5FB2F  7100C0            add     #-40h, sp, sp
loc_FFF5FB32:
  ; XREF IN: 0xFFF5FB46(Code_Near_Jump), 0xFFF5FBBC(Code_Near_Jump), 0xFFF5FC32(Code_Near_Jump)
  FFF5FB32  710138            add     #40h+var_8, sp, r1
  FFF5FB35  6643              mov.l   #4, r3
  FFF5FB37  6602              mov.l   #0, r2
  FFF5FB39  7F88              sstr.b
  FFF5FB3B  710238            add     #40h+var_8, sp, r2
  FFF5FB3E  6611              mov.l   #1, r1
  FFF5FB40  05D40AFA          bsr.a   sub_FFF00614  ; XREF OUT: 0xFFF00614:sub_FFF00614
  FFF5FB44  6101              cmp     #0, r1
  FFF5FB46  21EC              bne.b   loc_FFF5FB32  ; XREF OUT: 0xFFF5FB32:loc_FFF5FB32
  FFF5FB48  AB85              mov.l   40h+var_8[sp], r5
  FFF5FB4A  EF58              mov.l   r5, r8
  FFF5FB4C  6115              cmp     #1, r5
  FFF5FB4E  2071              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB50  6125              cmp     #2, r5
  FFF5FB52  206D              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB54  6135              cmp     #3, r5
  FFF5FB56  2069              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB58  6145              cmp     #4, r5
  FFF5FB5A  2065              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB5C  6155              cmp     #5, r5
  FFF5FB5E  2061              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB60  6165              cmp     #6, r5
  FFF5FB62  205D              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB64  6175              cmp     #7, r5
  FFF5FB66  2059              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB68  6185              cmp     #8, r5
  FFF5FB6A  2055              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB6C  6195              cmp     #9, r5
  FFF5FB6E  2051              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB70  61A5              cmp     #0Ah, r5
  FFF5FB72  204D              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB74  61B5              cmp     #0Bh, r5
  FFF5FB76  2049              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB78  61C5              cmp     #0Ch, r5
  FFF5FB7A  2045              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB7C  61D5              cmp     #0Dh, r5
  FFF5FB7E  2041              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB80  61E5              cmp     #0Eh, r5
  FFF5FB82  203D              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB84  61F5              cmp     #0Fh, r5
  FFF5FB86  2039              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB88  755510            cmp     #10h, r5
  FFF5FB8B  2034              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB8D  755511            cmp     #11h, r5
  FFF5FB90  202F              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB92  755512            cmp     #12h, r5
  FFF5FB95  202A              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB97  755513            cmp     #13h, r5
  FFF5FB9A  2025              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FB9C  755519            cmp     #19h, r5
  FFF5FB9F  2020              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBA1  755514            cmp     #14h, r5
  FFF5FBA4  201B              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBA6  755515            cmp     #15h, r5
  FFF5FBA9  2016              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBAB  755516            cmp     #16h, r5
  FFF5FBAE  2011              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBB0  755517            cmp     #17h, r5
  FFF5FBB3  200C              beq.b   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBB5  755518            cmp     #18h, r5
  FFF5FBB8  17                beq.s   loc_FFF5FBBF  ; XREF OUT: 0xFFF5FBBF:loc_FFF5FBBF
  FFF5FBB9  75551A            cmp     #1Ah, r5
  FFF5FBBC  3B76FF            bne.w   loc_FFF5FB32  ; XREF OUT: 0xFFF5FB32:loc_FFF5FB32
loc_FFF5FBBF:
  ; XREF IN: 0xFFF5FB4E(Code_Near_Jump), 0xFFF5FB52(Code_Near_Jump), 0xFFF5FB56(Code_Near_Jump), 0xFFF5FB5A(Code_Near_Jump), 0xFFF5FB5E(Code_Near_Jump), 0xFFF5FB62(Code_Near_Jump), 0xFFF5FB66(Code_Near_Jump), 0xFFF5FB6A(Code_Near_Jump), ... (+17)
  FFF5FBBF  6641              mov.l   #4, r1
  FFF5FBC1  05CB0AFA          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
loc_FFF5FBC5:
  ; XREF IN: 0xFFF5FBE8(Code_Near_Jump)
  FFF5FBC5  6606              mov.l   #0, r6
  FFF5FBC7  EF07              mov.l   sp, r7
loc_FFF5FBC9:
  ; XREF IN: 0xFFF5FBE3(Code_Near_Jump)
  FFF5FBC9  71013C            add     #40h+var_4, sp, r1
  FFF5FBCC  3942FD            bsr.w   sub_FFF5F90E  ; XREF OUT: 0xFFF5F90E:sub_FFF5F90E
  FFF5FBCF  6101              cmp     #0, r1
  FFF5FBD1  18                bne.s   loc_FFF5FBD9  ; XREF OUT: 0xFFF5FBD9:loc_FFF5FBD9
  FFF5FBD2  6641              mov.l   #4, r1
  FFF5FBD4  057C0AFA          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF5FBD8  0C                bra.s   loc_FFF5FBDC  ; XREF OUT: 0xFFF5FBDC:loc_FFF5FBDC
loc_FFF5FBD9:
  ; XREF IN: 0xFFF5FBD1(Code_Near_Jump)
  FFF5FBD9  C1073C            mov.b   40h+var_4[sp], [r7]
loc_FFF5FBDC:
  ; XREF IN: 0xFFF5FBD8(Code_Near_Jump)
  FFF5FBDC  6216              add     #1, r6
  FFF5FBDE  6217              add     #1, r7
  FFF5FBE0  755630            cmp     #30h, r6 ; '0'
  FFF5FBE3  23E6              bltu.b  loc_FFF5FBC9  ; XREF OUT: 0xFFF5FBC9:loc_FFF5FBC9
  FFF5FBE5  068408            cmp     [sp].l, r8
  FFF5FBE8  21DD              bne.b   loc_FFF5FBC5  ; XREF OUT: 0xFFF5FBC5:loc_FFF5FBC5
  FFF5FBEA  6641              mov.l   #4, r1
  FFF5FBEC  05640AFA          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF5FBF0  FB42B076F8FF      mov.l   #byte_FFF876B0, r4; BE32 fn -> 0xFFF5FC35  ; XREF OUT: 0xFFF876B0:byte_FFF876B0
  FFF5FBF6  FE6846            mov.l   [r8, r4], r6
  FFF5FBF9  7100D0            add     #-30h, sp, sp
  FFF5FBFC  710230            add     #70h+var_40, sp, r2
  FFF5FBFF  EF01              mov.l   sp, r1
  FFF5FC01  754330            mov.l   #30h, r3 ; '0'
  FFF5FC04  7F8F              smovf
  FFF5FC06  7F16              jsr     r6
  FFF5FC08  710030            add     #30h, sp, sp ; '0'
  FFF5FC0B  A309              mov.l   r1, 40h+var_C[sp]
  FFF5FC0D  E500010C          mov.l   40h+var_3C[sp], 40h+var_10[sp]
loc_FFF5FC11:
  ; XREF IN: 0xFFF5FC28(Code_Near_Jump)
  FFF5FC11  6651              mov.l   #5, r1
  FFF5FC13  05790AFA          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF5FC17  AB01              mov.l   40h+var_10[sp], r1
  FFF5FC19  AB0A              mov.l   40h+var_C[sp], r2
  FFF5FC1B  3959FD            bsr.w   sub_FFF5F974  ; XREF OUT: 0xFFF5F974:sub_FFF5F974
  FFF5FC1E  EF16              mov.l   r1, r6
  FFF5FC20  6651              mov.l   #5, r1
  FFF5FC22  052E0AFA          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF5FC26  6116              cmp     #1, r6
  FFF5FC28  21E9              bne.b   loc_FFF5FC11  ; XREF OUT: 0xFFF5FC11:loc_FFF5FC11
  FFF5FC2A  6612              mov.l   #1, r2
  FFF5FC2C  EF21              mov.l   r2, r1
  FFF5FC2E  05130AFA          bsr.a   sub_FFF00641  ; XREF OUT: 0xFFF00641:sub_FFF00641
  FFF5FC32  3800FF            bra.w   loc_FFF5FB32  ; XREF OUT: 0xFFF5FB32:loc_FFF5FB32
