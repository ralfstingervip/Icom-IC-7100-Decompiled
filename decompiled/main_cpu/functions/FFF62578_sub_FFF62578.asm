; ============================================================================
; Function: sub_FFF62578
; Address:  0xFFF62578 - 0xFFF62664 (size=236 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF63AD7 (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF642EA (sub_FFF641EA) [Code_Near_Call]
; Strings referenced (8):
;   0xFFF9F0B8: 'LIST'
;   0xFFF9F078: 'INFO'
;   0xFFF9F0BD: 'ICRD'
;   0xFFF9F07D: 'INAM'
;   0xFFF9CE4D: 'IC-7100 Voice TX Data'
;   0xFFF9F0C2: 'ISFT'
;   0xFFF9F0C7: 'IC-7100 Ver'
;   0xFFF9F0D3: '1.11'
; ============================================================================

sub_FFF62578:
  ; XREF IN: 0xFFF63AD7(Code_Near_Call), 0xFFF642EA(Code_Near_Call)
  FFF62578  6E6A              pushm   r6-r10
  FFF6257A  EF28              mov.l   r2, r8
  FFF6257C  EF16              mov.l   r1, r6
  FFF6257E  FB22B8F0F9FF      mov.l   #aList, r2; "LIST"  ; XREF OUT: 0xFFF9F0B8:aList
  FFF62584  6653              mov.l   #5, r3
  FFF62586  EF1A              mov.l   r1, r10
  FFF62588  7F87              smovu
  FFF6258A  6246              add     #4, r6
  FFF6258C  6607              mov.l   #0, r7
  FFF6258E  EF69              mov.l   r6, r9
  FFF62590  FD2067            mov.b   r7, [r6+]
  FFF62593  FD2067            mov.b   r7, [r6+]
  FFF62596  FD2067            mov.b   r7, [r6+]
  FFF62599  FD2067            mov.b   r7, [r6+]
  FFF6259C  FB2278F0F9FF      mov.l   #aInfo, r2; "INFO"  ; XREF OUT: 0xFFF9F078:aInfo
  FFF625A2  EF61              mov.l   r6, r1
  FFF625A4  6653              mov.l   #5, r3
  FFF625A6  7F87              smovu
  FFF625A8  6246              add     #4, r6
  FFF625AA  FB22BDF0F9FF      mov.l   #aIcrd, r2; "ICRD"  ; XREF OUT: 0xFFF9F0BD:aIcrd
  FFF625B0  EF61              mov.l   r6, r1
  FFF625B2  6653              mov.l   #5, r3
  FFF625B4  7F87              smovu
  FFF625B6  6246              add     #4, r6
  FFF625B8  66B5              mov.l   #0Bh, r5
  FFF625BA  FD2065            mov.b   r5, [r6+]
  FFF625BD  FD2067            mov.b   r7, [r6+]
  FFF625C0  FD2067            mov.b   r7, [r6+]
  FFF625C3  FD2067            mov.b   r7, [r6+]
  FFF625C6  FB22F2160100      mov.l   #byte_116F2, r2  ; XREF OUT: 0x000116F2:byte_116F2
  FFF625CC  66A3              mov.l   #0Ah, r3
  FFF625CE  EF61              mov.l   r6, r1
  FFF625D0  7F8F              smovf
  FFF625D2  62A6              add     #0Ah, r6
  FFF625D4  FD2067            mov.b   r7, [r6+]
  FFF625D7  FD2067            mov.b   r7, [r6+]
  FFF625DA  FB227DF0F9FF      mov.l   #aInam, r2; "INAM"  ; XREF OUT: 0xFFF9F07D:aInam
  FFF625E0  EF61              mov.l   r6, r1
  FFF625E2  6653              mov.l   #5, r3
  FFF625E4  7F87              smovu
  FFF625E6  6246              add     #4, r6
  FFF625E8  754527            mov.l   #27h, r5 ; '''
  FFF625EB  FD2065            mov.b   r5, [r6+]
  FFF625EE  FD2067            mov.b   r7, [r6+]
  FFF625F1  FD2067            mov.b   r7, [r6+]
  FFF625F4  FD2067            mov.b   r7, [r6+]
  FFF625F7  FB224DCEF9FF      mov.l   #aIc7100VoiceTxD, r2; "IC-7100 Voice TX Data"  ; XREF OUT: 0xFFF9CE4D:aIc7100VoiceTxD
  FFF625FD  EF61              mov.l   r6, r1
  FFF625FF  FB36FF            mov.l   #-1, r3
  FFF62602  7F87              smovu
  FFF62604  716615            add     #15h, r6, r6
  FFF62607  754420            mov.l   #20h, r4 ; ' '
  FFF6260A  FD2064            mov.b   r4, [r6+]
  FFF6260D  EF61              mov.l   r6, r1
  FFF6260F  EF82              mov.l   r8, r2
  FFF62611  FB36FF            mov.l   #-1, r3
  FFF62614  7F87              smovu
  FFF62616  716610            add     #10h, r6, r6
  FFF62619  FD2067            mov.b   r7, [r6+]
  FFF6261C  FD2067            mov.b   r7, [r6+]
  FFF6261F  FB22C2F0F9FF      mov.l   #aIsft, r2; "ISFT"  ; XREF OUT: 0xFFF9F0C2:aIsft
  FFF62625  EF61              mov.l   r6, r1
  FFF62627  6653              mov.l   #5, r3
  FFF62629  7F87              smovu
  FFF6262B  6246              add     #4, r6
  FFF6262D  754510            mov.l   #10h, r5
  FFF62630  FD2065            mov.b   r5, [r6+]
  FFF62633  FD2067            mov.b   r7, [r6+]
  FFF62636  FD2067            mov.b   r7, [r6+]
  FFF62639  FD2067            mov.b   r7, [r6+]
  FFF6263C  FB22C7F0F9FF      mov.l   #aIc7100Ver, r2; "IC-7100 Ver"  ; XREF OUT: 0xFFF9F0C7:aIc7100Ver
  FFF62642  EF61              mov.l   r6, r1
  FFF62644  66C3              mov.l   #0Ch, r3
  FFF62646  7F87              smovu
  FFF62648  62B6              add     #0Bh, r6
  FFF6264A  FB42D3F0F9FF      mov.l   #a111_0, r4; "1.11"  ; XREF OUT: 0xFFF9F0D3:a111_0
  FFF62650  E046              mov.l   [r4], [r6]
  FFF62652  6246              add     #4, r6
  FFF62654  F86400            mov.b   #0, [r6]
  FFF62657  43A6              sub     r10, r6
  FFF62659  6076              sub     #7, r6
  FFF6265B  C396              mov.b   r6, [r9]
  FFF6265D  6286              add     #8, r6
  FFF6265F  5B61              movu.b  r6, r1
  FFF62661  3F6A05            rtsd    #14h, r6-r10
