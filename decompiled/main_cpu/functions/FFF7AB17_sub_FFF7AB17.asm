; ============================================================================
; Function: sub_FFF7AB17
; Address:  0xFFF7AB17 - 0xFFF7AC43 (size=300 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5D009 (sub_FFF5CFEE) [Code_Near_Call]
;   <- 0xFFF5D061 (sub_FFF5D03E) [Code_Near_Call]
;   <- 0xFFF5D099 (sub_FFF5D03E) [Code_Near_Call]
;   <- 0xFFF72007 (sub_FFF71FD9) [Code_Near_Call]
;   <- 0xFFF76300 (sub_FFF762B6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A9AC (sub_FFF7A9AC) [Code_Near_Call]
;   -> 0xFFF7A90C (sub_FFF7A90C) [Code_Near_Call]
; ============================================================================

sub_FFF7AB17:
  ; XREF IN: 0xFFF5D009(Code_Near_Call), 0xFFF5D061(Code_Near_Call), 0xFFF5D099(Code_Near_Call), 0xFFF72007(Code_Near_Call), 0xFFF76300(Code_Near_Call)
  FFF7AB17  6E69              pushm   r6-r9
  FFF7AB19  FB52082C0000      mov.l   #byte_2C08, r5  ; XREF OUT: 0x00002C08:byte_2C08
  FFF7AB1F  EC54              mov.l   [r5], r4
  FFF7AB21  EF29              mov.l   r2, r9
  FFF7AB23  FF2314            add     r1, r4, r3
  FFF7AB26  7E14              neg     r4
  FFF7AB28  4741              cmp     r4, r1
  FFF7AB2A  2916              blt.b   loc_FFF7AB40  ; XREF OUT: 0xFFF7AB40:loc_FFF7AB40
  FFF7AB2C  FB2E805101        mov.l   #byte_15180, r2  ; XREF OUT: 0x00015180:byte_15180
  FFF7AB31  EF34              mov.l   r3, r4
  FFF7AB33  FC2724            divu    r2, r4
  FFF7AB36  FF3542            mul     r4, r2, r5
  FFF7AB39  EF47              mov.l   r4, r7
  FFF7AB3B  FF0853            sub     r5, r3, r8
  FFF7AB3E  2E1C              bra.b   loc_FFF7AB5A  ; XREF OUT: 0xFFF7AB5A:loc_FFF7AB5A
loc_FFF7AB40:
  ; XREF IN: 0xFFF7AB2A(Code_Near_Jump)
  FFF7AB40  7E13              neg     r3
  FFF7AB42  FB2E805101        mov.l   #byte_15180, r2  ; XREF OUT: 0x00015180:byte_15180
  FFF7AB47  73347F5101        add     #1517Fh, r3, r4
  FFF7AB4C  FC2724            divu    r2, r4
  FFF7AB4F  FF3542            mul     r4, r2, r5
  FFF7AB52  FF0853            sub     r5, r3, r8
  FFF7AB55  FC0747            neg     r4, r7
  FFF7AB58  7E18              neg     r8
loc_FFF7AB5A:
  ; XREF IN: 0xFFF7AB3E(Code_Near_Jump)
  FFF7AB5A  FB42042C0000      mov.l   #byte_2C04, r4  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AB60  EC45              mov.l   [r4], r5
  FFF7AB62  6105              cmp     #0, r5
  FFF7AB64  2805              bge.b   loc_FFF7AB69  ; XREF OUT: 0xFFF7AB69:loc_FFF7AB69
  FFF7AB66  3946FE            bsr.w   sub_FFF7A9AC  ; XREF OUT: 0xFFF7A9AC:sub_FFF7A9AC
loc_FFF7AB69:
  ; XREF IN: 0xFFF7AB64(Code_Near_Jump)
  FFF7AB69  FB42042C0000      mov.l   #byte_2C04, r4  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AB6F  068847            add     [r4].l, r7
  FFF7AB72  2605              bpz.b   loc_FFF7AB77  ; XREF OUT: 0xFFF7AB77:loc_FFF7AB77
  FFF7AB74  38C900            bra.w   loc_FFF7AC3D  ; XREF OUT: 0xFFF7AC3D:loc_FFF7AC3D
loc_FFF7AB77:
  ; XREF IN: 0xFFF7AB72(Code_Near_Jump)
  FFF7AB77  717506            add     #6, r7, r5
  FFF7AB7A  5B54              movu.b  r5, r4
  FFF7AB7C  EF45              mov.l   r4, r5
  FFF7AB7E  FD748507          div     #7, r5
  FFF7AB82  6375              mul     #7, r5
  FFF7AB84  4354              sub     r5, r4
  FFF7AB86  EF76              mov.l   r7, r6
  FFF7AB88  C79405            mov.b   r4, 5[r9]
  FFF7AB8B  FD78866D01        div     #16Dh, r6
  FFF7AB90  0B                bra.s   loc_FFF7AB93  ; XREF OUT: 0xFFF7AB93:loc_FFF7AB93
loc_FFF7AB91:
  ; XREF IN: 0xFFF7AB9E(Code_Near_Jump)
  FFF7AB91  6016              sub     #1, r6
loc_FFF7AB93:
  ; XREF IN: 0xFFF7AB90(Code_Near_Jump)
  FFF7AB93  6613              mov.l   #1, r3
  FFF7AB95  EF32              mov.l   r3, r2
  FFF7AB97  EF61              mov.l   r6, r1
  FFF7AB99  3973FD            bsr.w   sub_FFF7A90C  ; XREF OUT: 0xFFF7A90C:sub_FFF7A90C
  FFF7AB9C  4717              cmp     r1, r7
  FFF7AB9E  29F3              blt.b   loc_FFF7AB91  ; XREF OUT: 0xFFF7AB91:loc_FFF7AB91
  FFF7ABA0  DF63              mov.w   r6, r3
  FFF7ABA2  EF34              mov.l   r3, r4
  FFF7ABA4  FD748404          div     #4, r4
  FFF7ABA8  6344              mul     #4, r4
  FFF7ABAA  D79303            mov.w   r3, 6[r9]
  FFF7ABAD  4317              sub     r1, r7
  FFF7ABAF  6601              mov.l   #0, r1
  FFF7ABB1  FF0543            sub     r4, r3, r5
  FFF7ABB4  2121              bne.b   loc_FFF7ABD5  ; XREF OUT: 0xFFF7ABD5:loc_FFF7ABD5
  FFF7ABB6  EF34              mov.l   r3, r4
  FFF7ABB8  FD748464          div     #64h, r4 ; 'd'
  FFF7ABBC  751464            mul     #64h, r4 ; 'd'
  FFF7ABBF  FF0543            sub     r4, r3, r5
  FFF7ABC2  2111              bne.b   loc_FFF7ABD3  ; XREF OUT: 0xFFF7ABD3:loc_FFF7ABD3
  FFF7ABC4  EF34              mov.l   r3, r4
  FFF7ABC6  FD78849001        div     #190h, r4
  FFF7ABCB  76149001          mul     #190h, r4
  FFF7ABCF  FF0543            sub     r4, r3, r5
  FFF7ABD2  1B                bne.s   loc_FFF7ABD5  ; XREF OUT: 0xFFF7ABD5:loc_FFF7ABD5
loc_FFF7ABD3:
  ; XREF IN: 0xFFF7ABC2(Code_Near_Jump)
  FFF7ABD3  6611              mov.l   #1, r1
loc_FFF7ABD5:
  ; XREF IN: 0xFFF7ABB4(Code_Near_Jump), 0xFFF7ABD2(Code_Near_Jump)
  FFF7ABD5  FBF2DE6FF9FF      mov.l   #unk_FFF96FDE, r15  ; XREF OUT: 0xFFF96FDE:unk_FFF96FDE
  FFF7ABDB  EFF4              mov.l   r15, r4
  FFF7ABDD  6603              mov.l   #0, r3
  FFF7ABDF  66C2              mov.l   #0Ch, r2
loc_FFF7ABE1:
  ; XREF IN: 0xFFF7ABF6(Code_Near_Jump)
  FFF7ABE1  DC45              mov.w   [r4], r5
  FFF7ABE3  6101              cmp     #0, r1
  FFF7ABE5  17                beq.s   loc_FFF7ABEC  ; XREF OUT: 0xFFF7ABEC:loc_FFF7ABEC
  FFF7ABE6  6123              cmp     #2, r3
  FFF7ABE8  2904              blt.b   loc_FFF7ABEC  ; XREF OUT: 0xFFF7ABEC:loc_FFF7ABEC
  FFF7ABEA  6215              add     #1, r5
loc_FFF7ABEC:
  ; XREF IN: 0xFFF7ABE5(Code_Near_Jump), 0xFFF7ABE8(Code_Near_Jump)
  FFF7ABEC  4775              cmp     r7, r5
  FFF7ABEE  2A0A              bgt.b   loc_FFF7ABF8  ; XREF OUT: 0xFFF7ABF8:loc_FFF7ABF8
  FFF7ABF0  6213              add     #1, r3
  FFF7ABF2  6224              add     #2, r4
  FFF7ABF4  6012              sub     #1, r2
  FFF7ABF6  21EB              bne.b   loc_FFF7ABE1  ; XREF OUT: 0xFFF7ABE1:loc_FFF7ABE1
loc_FFF7ABF8:
  ; XREF IN: 0xFFF7ABEE(Code_Near_Jump)
  FFF7ABF8  C79304            mov.b   r3, 4[r9]
  FFF7ABFB  602F              sub     #2, r15
  FFF7ABFD  FE53F5            mov.w   [r3, r15], r5
  FFF7AC00  4357              sub     r5, r7
  FFF7AC02  6101              cmp     #0, r1
  FFF7AC04  17                beq.s   loc_FFF7AC0B  ; XREF OUT: 0xFFF7AC0B:loc_FFF7AC0B
  FFF7AC05  6123              cmp     #2, r3
  FFF7AC07  2904              blt.b   loc_FFF7AC0B  ; XREF OUT: 0xFFF7AC0B:loc_FFF7AC0B
  FFF7AC09  6017              sub     #1, r7
loc_FFF7AC0B:
  ; XREF IN: 0xFFF7AC04(Code_Near_Jump), 0xFFF7AC07(Code_Near_Jump)
  FFF7AC0B  EF85              mov.l   r8, r5
  FFF7AC0D  FD7885100E        div     #0E10h, r5
  FFF7AC12  5B54              movu.b  r5, r4
  FFF7AC14  7614100E          mul     #0E10h, r4
  FFF7AC18  6217              add     #1, r7
  FFF7AC1A  4348              sub     r4, r8
  FFF7AC1C  C79703            mov.b   r7, 3[r9]
  FFF7AC1F  C79502            mov.b   r5, 2[r9]
  FFF7AC22  EF85              mov.l   r8, r5
  FFF7AC24  FD74853C          div     #3Ch, r5 ; '<'
  FFF7AC28  C79501            mov.b   r5, 1[r9]
  FFF7AC2B  EF85              mov.l   r8, r5
  FFF7AC2D  FD74853C          div     #3Ch, r5 ; '<'
  FFF7AC31  75153C            mul     #3Ch, r5 ; '<'
  FFF7AC34  4358              sub     r5, r8
  FFF7AC36  C398              mov.b   r8, [r9]
  FFF7AC38  6601              mov.l   #0, r1
  FFF7AC3A  3F6904            rtsd    #10h, r6-r9
loc_FFF7AC3D:
  ; XREF IN: 0xFFF7AB74(Code_Near_Jump)
  FFF7AC3D  FB16FF            mov.l   #-1, r1
  FFF7AC40  3F6904            rtsd    #10h, r6-r9
