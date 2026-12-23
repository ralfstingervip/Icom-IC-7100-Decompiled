; ============================================================================
; Function: sub_FFF7B729
; Address:  0xFFF7B729 - 0xFFF7B834 (size=477 bytes, chunks=2)
; Callers (32):
;   <- 0xFFF1B070 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B094 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B0B8 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B206 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B226 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF406A7 (sub_FFF4068F) [Code_Near_Call]
;   <- 0xFFF5426E (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54294 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF542B8 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5443E (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5445E (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5B1CD (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B21A (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B267 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2B4 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C824 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C87A (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C924 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C969 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7B065 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B0BF (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B121 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B16E (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B20E (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B26C (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B2D2 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B323 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B3DA (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B3F1 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B53A (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7B551 (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7C1B2 (sub_FFF7C0B4) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF7B729..0xFFF7B834 ---
sub_FFF7B729:
  ; XREF IN: 0xFFF1B070(Code_Near_Call), 0xFFF1B094(Code_Near_Call), 0xFFF1B0B8(Code_Near_Call), 0xFFF1B206(Code_Near_Call), 0xFFF1B226(Code_Near_Call), 0xFFF406A7(Code_Near_Call), 0xFFF5426E(Code_Near_Call), 0xFFF54294(Code_Near_Call), ... (+24)
  FFF7B729  6E67              pushm   r6-r7
  FFF7B72B  EF27              mov.l   r2, r7
  FFF7B72D  FC3747            xor     r4, r7
  FFF7B730  EF25              mov.l   r2, r5
  FFF7B732  6945              shlr    #14h, r5
  FFF7B734  7625FF07          and     #7FFh, r5
  FFF7B738  EF46              mov.l   r4, r6
  FFF7B73A  6946              shlr    #14h, r6
  FFF7B73C  7626FF07          and     #7FFh, r6
  FFF7B740  7722FFFF0F        and     #0FFFFFh, r2
  FFF7B745  7724FFFF0F        and     #0FFFFFh, r4
  FFF7B74A  7605FF07          cmp     #7FFh, r5
  FFF7B74E  3A09FF            beq.w   loc_FFF7B657  ; XREF OUT: 0xFFF7B657:loc_FFF7B657
  FFF7B751  7606FF07          cmp     #7FFh, r6
  FFF7B755  3A11FF            beq.w   loc_FFF7B666  ; XREF OUT: 0xFFF7B666:loc_FFF7B666
  FFF7B758  6105              cmp     #0, r5
  FFF7B75A  3A14FF            beq.w   loc_FFF7B66E  ; XREF OUT: 0xFFF7B66E:loc_FFF7B66E
loc_FFF7B75D:
  ; XREF IN: 0xFFF7B689(Code_Near_Jump), 0xFFF7B696(Code_Near_Jump), 0xFFF7B6A3(Code_Near_Jump), 0xFFF7B6B0(Code_Near_Jump), 0xFFF7B6BD(Code_Near_Jump)
  FFF7B75D  6106              cmp     #0, r6
  FFF7B75F  3A63FF            beq.w   loc_FFF7B6C2  ; XREF OUT: 0xFFF7B6C2:loc_FFF7B6C2
loc_FFF7B762:
  ; XREF IN: 0xFFF7B6D0(Code_Near_Jump), 0xFFF7B6DD(Code_Near_Jump), 0xFFF7B6E8(Code_Near_Jump), 0xFFF7B6F2(Code_Near_Jump), 0xFFF7B6FC(Code_Near_Jump)
  FFF7B762  4365              sub     r6, r5
  FFF7B764  7255FF03          add     #3FFh, r5, r5
  FFF7B768  EF5F              mov.l   r5, r15
  FFF7B76A  750FCC            cmp     #-34h, r15
  FFF7B76D  2993              blt.b   loc_FFF7B700  ; XREF OUT: 0xFFF7B700:loc_FFF7B700
  FFF7B76F  7732000010        or      #100000h, r2
  FFF7B774  7734000010        or      #100000h, r4
  FFF7B779  6606              mov.l   #0, r6
  FFF7B77B  FBEA0001          mov.l   #100h, r14
  FFF7B77F  6C13              shll    #1, r3
  FFF7B781  7E54              rolc    r4
loc_FFF7B783:
  ; XREF IN: 0xFFF7B792(Code_Near_Jump), 0xFFF7B79F(Code_Near_Jump)
  FFF7B783  6C11              shll    #1, r1
  FFF7B785  7E52              rolc    r2
  FFF7B787  230F              bltu.b  loc_FFF7B796  ; XREF OUT: 0xFFF7B796:loc_FFF7B796
  FFF7B789  4B31              add     r3, r1
  FFF7B78B  FC0B42            adc     r4, r2
  FFF7B78E  7E5E              rolc    r14
  FFF7B790  7E56              rolc    r6
  FFF7B792  23F1              bltu.b  loc_FFF7B783  ; XREF OUT: 0xFFF7B783:loc_FFF7B783
  FFF7B794  2E0D              bra.b   loc_FFF7B7A1  ; XREF OUT: 0xFFF7B7A1:loc_FFF7B7A1
loc_FFF7B796:
  ; XREF IN: 0xFFF7B787(Code_Near_Jump)
  FFF7B796  4331              sub     r3, r1
  FFF7B798  FC0342            sbb     r4, r2
  FFF7B79B  7E5E              rolc    r14
  FFF7B79D  7E56              rolc    r6
  FFF7B79F  23E4              bltu.b  loc_FFF7B783  ; XREF OUT: 0xFFF7B783:loc_FFF7B783
loc_FFF7B7A1:
  ; XREF IN: 0xFFF7B794(Code_Near_Jump)
  FFF7B7A1  7C0E              btst    #0, r14
  FFF7B7A3  1E                bne.s   loc_FFF7B7A9  ; XREF OUT: 0xFFF7B7A9:loc_FFF7B7A9
  FFF7B7A4  4B31              add     r3, r1
  FFF7B7A6  FC0B42            adc     r4, r2
loc_FFF7B7A9:
  ; XREF IN: 0xFFF7B7A3(Code_Near_Jump)
  FFF7B7A9  5721              or      r2, r1
  FFF7B7AB  13                beq.s   loc_FFF7B7AE  ; XREF OUT: 0xFFF7B7AE:loc_FFF7B7AE
  FFF7B7AC  780E              bset    #0, r14
loc_FFF7B7AE:
  ; XREF IN: 0xFFF7B7AB(Code_Near_Jump)
  FFF7B7AE  740600008000      cmp     #800000h, r6
  FFF7B7B4  2808              bge.b   loc_FFF7B7BC  ; XREF OUT: 0xFFF7B7BC:loc_FFF7B7BC
  FFF7B7B6  6C1E              shll    #1, r14
  FFF7B7B8  7E56              rolc    r6
  FFF7B7BA  601F              sub     #1, r15
loc_FFF7B7BC:
  ; XREF IN: 0xFFF7B7B4(Code_Near_Jump)
  FFF7B7BC  760FFF07          cmp     #7FFh, r15
  FFF7B7C0  2905              blt.b   loc_FFF7B7C5  ; XREF OUT: 0xFFF7B7C5:loc_FFF7B7C5
  FFF7B7C2  3849FF            bra.w   loc_FFF7B70B  ; XREF OUT: 0xFFF7B70B:loc_FFF7B70B
loc_FFF7B7C5:
  ; XREF IN: 0xFFF7B7C0(Code_Near_Jump)
  FFF7B7C5  610F              cmp     #0, r15
  FFF7B7C7  2A2E              bgt.b   loc_FFF7B7F5  ; XREF OUT: 0xFFF7B7F5:loc_FFF7B7F5
loc_FFF7B7C9:
  ; XREF IN: 0xFFF7B7D7(Code_Near_Jump)
  FFF7B7C9  6816              shlr    #1, r6
  FFF7B7CB  7E4E              rorc    r14
  FFF7B7CD  2304              bltu.b  loc_FFF7B7D1  ; XREF OUT: 0xFFF7B7D1:loc_FFF7B7D1
  FFF7B7CF  780E              bset    #0, r14
loc_FFF7B7D1:
  ; XREF IN: 0xFFF7B7CD(Code_Near_Jump)
  FFF7B7D1  610F              cmp     #0, r15
  FFF7B7D3  2606              bpz.b   loc_FFF7B7D9  ; XREF OUT: 0xFFF7B7D9:loc_FFF7B7D9
  FFF7B7D5  621F              add     #1, r15
  FFF7B7D7  2EF2              bra.b   loc_FFF7B7C9  ; XREF OUT: 0xFFF7B7C9:loc_FFF7B7C9
loc_FFF7B7D9:
  ; XREF IN: 0xFFF7B7D3(Code_Near_Jump)
  FFF7B7D9  7C2E              btst    #2, r14
  FFF7B7DB  2018              beq.b   loc_FFF7B7F3  ; XREF OUT: 0xFFF7B7F3:loc_FFF7B7F3
  FFF7B7DD  EFE1              mov.l   r14, r1
  FFF7B7DF  64B1              and     #0Bh, r1
  FFF7B7E1  2012              beq.b   loc_FFF7B7F3  ; XREF OUT: 0xFFF7B7F3:loc_FFF7B7F3
  FFF7B7E3  628E              add     #8, r14
  FFF7B7E5  230E              bltu.b  loc_FFF7B7F3  ; XREF OUT: 0xFFF7B7F3:loc_FFF7B7F3
  FFF7B7E7  6216              add     #1, r6
  FFF7B7E9  740600008000      cmp     #800000h, r6
  FFF7B7EF  2904              blt.b   loc_FFF7B7F3  ; XREF OUT: 0xFFF7B7F3:loc_FFF7B7F3
  FFF7B7F1  621F              add     #1, r15
loc_FFF7B7F3:
  ; XREF IN: 0xFFF7B7DB(Code_Near_Jump), 0xFFF7B7E1(Code_Near_Jump), 0xFFF7B7E5(Code_Near_Jump), 0xFFF7B7EF(Code_Near_Jump)
  FFF7B7F3  2E20              bra.b   loc_FFF7B813  ; XREF OUT: 0xFFF7B813:loc_FFF7B813
loc_FFF7B7F5:
  ; XREF IN: 0xFFF7B7C7(Code_Near_Jump)
  FFF7B7F5  7C2E              btst    #2, r14
  FFF7B7F7  201C              beq.b   loc_FFF7B813  ; XREF OUT: 0xFFF7B813:loc_FFF7B813
  FFF7B7F9  EFE1              mov.l   r14, r1
  FFF7B7FB  64B1              and     #0Bh, r1
  FFF7B7FD  2016              beq.b   loc_FFF7B813  ; XREF OUT: 0xFFF7B813:loc_FFF7B813
  FFF7B7FF  628E              add     #8, r14
  FFF7B801  2304              bltu.b  loc_FFF7B805  ; XREF OUT: 0xFFF7B805:loc_FFF7B805
  FFF7B803  6216              add     #1, r6
loc_FFF7B805:
  ; XREF IN: 0xFFF7B801(Code_Near_Jump)
  FFF7B805  740600000001      cmp     #1000000h, r6
  FFF7B80B  2908              blt.b   loc_FFF7B813  ; XREF OUT: 0xFFF7B813:loc_FFF7B813
  FFF7B80D  6816              shlr    #1, r6
  FFF7B80F  7E4E              rorc    r14
  FFF7B811  621F              add     #1, r15
loc_FFF7B813:
  ; XREF IN: 0xFFF7B7F3(Code_Near_Jump), 0xFFF7B7F7(Code_Near_Jump), 0xFFF7B7FD(Code_Near_Jump), 0xFFF7B80B(Code_Near_Jump)
  FFF7B813  683E              shlr    #3, r14
  FFF7B815  FDDD61            shll    #1Dh, r6, r1
  FFF7B818  571E              or      r1, r14
  FFF7B81A  6836              shlr    #3, r6
  FFF7B81C  7726FFFF0F        and     #0FFFFFh, r6
  FFF7B821  6D4F              shll    #14h, r15
  FFF7B823  57F6              or      r15, r6
  FFF7B825  742700000080      and     #80000000h, r7
  FFF7B82B  5776              or      r7, r6
  FFF7B82D  EFE1              mov.l   r14, r1
  FFF7B82F  EF62              mov.l   r6, r2
  FFF7B831  3F6702            rtsd    #8, r6-r7
; --- Chunk 0xFFF7B657..0xFFF7B729 ---
loc_FFF7B657:
  ; XREF IN: 0xFFF7B74E(Code_Near_Jump)
  FFF7B657  5721              or      r2, r1
  FFF7B659  3BC500            bne.w   loc_FFF7B71E  ; XREF OUT: 0xFFF7B71E:loc_FFF7B71E
  FFF7B65C  7606FF07          cmp     #7FFh, r6
  FFF7B660  3BAB00            bne.w   loc_FFF7B70B  ; XREF OUT: 0xFFF7B70B:loc_FFF7B70B
  FFF7B663  38BB00            bra.w   loc_FFF7B71E  ; XREF OUT: 0xFFF7B71E:loc_FFF7B71E
loc_FFF7B666:
  ; XREF IN: 0xFFF7B755(Code_Near_Jump)
  FFF7B666  5743              or      r4, r3
  FFF7B668  3BB600            bne.w   loc_FFF7B71E  ; XREF OUT: 0xFFF7B71E:loc_FFF7B71E
  FFF7B66B  389500            bra.w   loc_FFF7B700  ; XREF OUT: 0xFFF7B700:loc_FFF7B700
loc_FFF7B66E:
  ; XREF IN: 0xFFF7B75A(Code_Near_Jump)
  FFF7B66E  EF2E              mov.l   r2, r14
  FFF7B670  571E              or      r1, r14
  FFF7B672  210F              bne.b   loc_FFF7B681  ; XREF OUT: 0xFFF7B681:loc_FFF7B681
  FFF7B674  6106              cmp     #0, r6
  FFF7B676  3B8A00            bne.w   loc_FFF7B700  ; XREF OUT: 0xFFF7B700:loc_FFF7B700
  FFF7B679  5743              or      r4, r3
  FFF7B67B  3B8500            bne.w   loc_FFF7B700  ; XREF OUT: 0xFFF7B700:loc_FFF7B700
  FFF7B67E  38A000            bra.w   loc_FFF7B71E  ; XREF OUT: 0xFFF7B71E:loc_FFF7B71E
loc_FFF7B681:
  ; XREF IN: 0xFFF7B672(Code_Near_Jump)
  FFF7B681  6C11              shll    #1, r1
  FFF7B683  7E52              rolc    r2
  FFF7B685  7D42              btst    #14h, r2
  FFF7B687  2305              bltu.b  loc_FFF7B68C  ; XREF OUT: 0xFFF7B68C:loc_FFF7B68C
  FFF7B689  38D400            bra.w   loc_FFF7B75D  ; XREF OUT: 0xFFF7B75D:loc_FFF7B75D
loc_FFF7B68C:
  ; XREF IN: 0xFFF7B687(Code_Near_Jump), 0xFFF7B6C0(Code_Near_Jump)
  FFF7B68C  6015              sub     #1, r5
  FFF7B68E  6C11              shll    #1, r1
  FFF7B690  7E52              rolc    r2
  FFF7B692  7D42              btst    #14h, r2
  FFF7B694  2305              bltu.b  loc_FFF7B699  ; XREF OUT: 0xFFF7B699:loc_FFF7B699
  FFF7B696  38C700            bra.w   loc_FFF7B75D  ; XREF OUT: 0xFFF7B75D:loc_FFF7B75D
loc_FFF7B699:
  ; XREF IN: 0xFFF7B694(Code_Near_Jump)
  FFF7B699  6015              sub     #1, r5
  FFF7B69B  6C11              shll    #1, r1
  FFF7B69D  7E52              rolc    r2
  FFF7B69F  7D42              btst    #14h, r2
  FFF7B6A1  2305              bltu.b  loc_FFF7B6A6  ; XREF OUT: 0xFFF7B6A6:loc_FFF7B6A6
  FFF7B6A3  38BA00            bra.w   loc_FFF7B75D  ; XREF OUT: 0xFFF7B75D:loc_FFF7B75D
loc_FFF7B6A6:
  ; XREF IN: 0xFFF7B6A1(Code_Near_Jump)
  FFF7B6A6  6015              sub     #1, r5
  FFF7B6A8  6C11              shll    #1, r1
  FFF7B6AA  7E52              rolc    r2
  FFF7B6AC  7D42              btst    #14h, r2
  FFF7B6AE  2305              bltu.b  loc_FFF7B6B3  ; XREF OUT: 0xFFF7B6B3:loc_FFF7B6B3
  FFF7B6B0  38AD00            bra.w   loc_FFF7B75D  ; XREF OUT: 0xFFF7B75D:loc_FFF7B75D
loc_FFF7B6B3:
  ; XREF IN: 0xFFF7B6AE(Code_Near_Jump)
  FFF7B6B3  6015              sub     #1, r5
  FFF7B6B5  6C11              shll    #1, r1
  FFF7B6B7  7E52              rolc    r2
  FFF7B6B9  7D42              btst    #14h, r2
  FFF7B6BB  2305              bltu.b  loc_FFF7B6C0  ; XREF OUT: 0xFFF7B6C0:loc_FFF7B6C0
  FFF7B6BD  38A000            bra.w   loc_FFF7B75D  ; XREF OUT: 0xFFF7B75D:loc_FFF7B75D
loc_FFF7B6C0:
  ; XREF IN: 0xFFF7B6BB(Code_Near_Jump)
  FFF7B6C0  2ECC              bra.b   loc_FFF7B68C  ; XREF OUT: 0xFFF7B68C:loc_FFF7B68C
loc_FFF7B6C2:
  ; XREF IN: 0xFFF7B75F(Code_Near_Jump)
  FFF7B6C2  EF4E              mov.l   r4, r14
  FFF7B6C4  573E              or      r3, r14
  FFF7B6C6  2045              beq.b   loc_FFF7B70B  ; XREF OUT: 0xFFF7B70B:loc_FFF7B70B
  FFF7B6C8  6C13              shll    #1, r3
  FFF7B6CA  7E54              rolc    r4
  FFF7B6CC  7D44              btst    #14h, r4
  FFF7B6CE  2305              bltu.b  loc_FFF7B6D3  ; XREF OUT: 0xFFF7B6D3:loc_FFF7B6D3
  FFF7B6D0  389200            bra.w   loc_FFF7B762  ; XREF OUT: 0xFFF7B762:loc_FFF7B762
loc_FFF7B6D3:
  ; XREF IN: 0xFFF7B6CE(Code_Near_Jump), 0xFFF7B6FE(Code_Near_Jump)
  FFF7B6D3  6016              sub     #1, r6
  FFF7B6D5  6C13              shll    #1, r3
  FFF7B6D7  7E54              rolc    r4
  FFF7B6D9  7D44              btst    #14h, r4
  FFF7B6DB  2305              bltu.b  loc_FFF7B6E0  ; XREF OUT: 0xFFF7B6E0:loc_FFF7B6E0
  FFF7B6DD  388500            bra.w   loc_FFF7B762  ; XREF OUT: 0xFFF7B762:loc_FFF7B762
loc_FFF7B6E0:
  ; XREF IN: 0xFFF7B6DB(Code_Near_Jump)
  FFF7B6E0  6016              sub     #1, r6
  FFF7B6E2  6C13              shll    #1, r3
  FFF7B6E4  7E54              rolc    r4
  FFF7B6E6  7D44              btst    #14h, r4
  FFF7B6E8  227A              bgeu.b  loc_FFF7B762  ; XREF OUT: 0xFFF7B762:loc_FFF7B762
  FFF7B6EA  6016              sub     #1, r6
  FFF7B6EC  6C13              shll    #1, r3
  FFF7B6EE  7E54              rolc    r4
  FFF7B6F0  7D44              btst    #14h, r4
  FFF7B6F2  2270              bgeu.b  loc_FFF7B762  ; XREF OUT: 0xFFF7B762:loc_FFF7B762
  FFF7B6F4  6016              sub     #1, r6
  FFF7B6F6  6C13              shll    #1, r3
  FFF7B6F8  7E54              rolc    r4
  FFF7B6FA  7D44              btst    #14h, r4
  FFF7B6FC  2266              bgeu.b  loc_FFF7B762  ; XREF OUT: 0xFFF7B762:loc_FFF7B762
  FFF7B6FE  2ED5              bra.b   loc_FFF7B6D3  ; XREF OUT: 0xFFF7B6D3:loc_FFF7B6D3
loc_FFF7B700:
  ; XREF IN: 0xFFF7B66B(Code_Near_Jump), 0xFFF7B676(Code_Near_Jump), 0xFFF7B67B(Code_Near_Jump), 0xFFF7B76D(Code_Near_Jump)
  FFF7B700  6601              mov.l   #0, r1
  FFF7B702  6602              mov.l   #0, r2
  FFF7B704  6C17              shll    #1, r7
  FFF7B706  7E42              rorc    r2
  FFF7B708  3F6702            rtsd    #8, r6-r7
loc_FFF7B70B:
  ; XREF IN: 0xFFF7B660(Code_Near_Jump), 0xFFF7B6C6(Code_Near_Jump), 0xFFF7B7C2(Code_Near_Jump)
  FFF7B70B  FB220000F07F      mov.l   #7FF00000h, r2
  FFF7B711  6601              mov.l   #0, r1
  FFF7B713  742700000080      and     #80000000h, r7
  FFF7B719  5772              or      r7, r2
  FFF7B71B  3F6702            rtsd    #8, r6-r7
loc_FFF7B71E:
  ; XREF IN: 0xFFF7B659(Code_Near_Jump), 0xFFF7B663(Code_Near_Jump), 0xFFF7B668(Code_Near_Jump), 0xFFF7B67E(Code_Near_Jump)
  FFF7B71E  6601              mov.l   #0, r1
  FFF7B720  FB220000F87F      mov.l   #7FF80000h, r2
  FFF7B726  3F6702            rtsd    #8, r6-r7
