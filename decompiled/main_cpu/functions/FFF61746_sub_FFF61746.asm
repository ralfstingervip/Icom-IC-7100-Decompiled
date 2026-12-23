; ============================================================================
; Function: sub_FFF61746
; Address:  0xFFF61746 - 0xFFF618E4 (size=414 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61A91 (sub_FFF61A7F) [Code_Near_Call]
;   <- 0xFFF61B0C (sub_FFF61A7F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CE95: "--.--.---'- ---.--.---'-"
; ============================================================================

sub_FFF61746:
  ; XREF IN: 0xFFF61A91(Code_Near_Call), 0xFFF61B0C(Code_Near_Call)
  FFF61746  6E68              pushm   r6-r8
  FFF61748  6040              sub     #4, sp
  FFF6174A  EF26              mov.l   r2, r6
  FFF6174C  EF18              mov.l   r1, r8
  FFF6174E  FB2295CEF9FF      mov.l   #asc_FFF9CE95, r2; "--.--.---'- ---.--.---'-"  ; XREF OUT: 0xFFF9CE95:asc_FFF9CE95
  FFF61754  754318            mov.l   #18h, r3
  FFF61757  EF61              mov.l   r6, r1
  FFF61759  05A29E01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF6175D  6101              cmp     #0, r1
  FFF6175F  3A7201            beq.w   loc_FFF618D1  ; XREF OUT: 0xFFF618D1:loc_FFF618D1
  FFF61762  EF04              mov.l   sp, r4
  FFF61764  D060              mov.w   [r6], 4+var_4[sp]
  FFF61766  6623              mov.l   #2, r3
loc_FFF61768:
  ; XREF IN: 0xFFF61775(Code_Near_Jump)
  FFF61768  5845              movu.b  [r4], r5
  FFF6176A  755520            cmp     #20h, r5 ; ' '
  FFF6176D  1C                bne.s   loc_FFF61771  ; XREF OUT: 0xFFF61771:loc_FFF61771
  FFF6176E  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF61771:
  ; XREF IN: 0xFFF6176D(Code_Near_Jump)
  FFF61771  6214              add     #1, r4
  FFF61773  6013              sub     #1, r3
  FFF61775  21F3              bne.b   loc_FFF61768  ; XREF OUT: 0xFFF61768:loc_FFF61768
  FFF61777  EF01              mov.l   sp, r1
  FFF61779  6622              mov.l   #2, r2
  FFF6177B  05F596FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6177F  6101              cmp     #0, r1
  FFF61781  3A1C01            beq.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF61784  5805              movu.b  4+var_4[sp], r5
  FFF61786  7154D0            add     #-30h, r5, r4
  FFF61789  B00D              movu.b  4+var_3[sp], r5
  FFF6178B  63A4              mul     #0Ah, r4
  FFF6178D  7155D0            add     #-30h, r5, r5
  FFF61790  4B54              add     r5, r4
  FFF61792  5F47              movu.w  r4, r7
  FFF61794  75575A            cmp     #5Ah, r7 ; 'Z'
  FFF61797  2B05              ble.b   loc_FFF6179C  ; XREF OUT: 0xFFF6179C:loc_FFF6179C
  FFF61799  380401            bra.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
loc_FFF6179C:
  ; XREF IN: 0xFFF61797(Code_Near_Jump)
  FFF6179C  716103            add     #3, r6, r1
  FFF6179F  6622              mov.l   #2, r2
  FFF617A1  05CF96FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF617A5  6101              cmp     #0, r1
  FFF617A7  3AF600            beq.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF617AA  716106            add     #6, r6, r1
  FFF617AD  6632              mov.l   #3, r2
  FFF617AF  05C196FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF617B3  6101              cmp     #0, r1
  FFF617B5  3AE800            beq.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF617B8  B0ED              movu.b  3[r6], r5
  FFF617BA  B164              movu.b  4[r6], r4
  FFF617BC  76151027          mul     #2710h, r5
  FFF617C0  7614E803          mul     #3E8h, r4
  FFF617C4  4B45              add     r4, r5
  FFF617C6  B1E4              movu.b  6[r6], r4
  FFF617C8  751464            mul     #64h, r4 ; 'd'
  FFF617CB  4B45              add     r4, r5
  FFF617CD  B1EC              movu.b  7[r6], r4
  FFF617CF  63A4              mul     #0Ah, r4
  FFF617D1  4B45              add     r4, r5
  FFF617D3  7355E0DCF7        add     #-82320h, r5, r5
  FFF617D8  496508            add     8[r6], r5
  FFF617DB  7154D0            add     #-30h, r5, r4
  FFF617DE  77045FEA00        cmp     #0EA5Fh, r4
  FFF617E3  2505              bleu.b  loc_FFF617E8  ; XREF OUT: 0xFFF617E8:loc_FFF617E8
  FFF617E5  38B800            bra.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
loc_FFF617E8:
  ; XREF IN: 0xFFF617E3(Code_Near_Jump)
  FFF617E8  75575A            cmp     #5Ah, r7 ; 'Z'
  FFF617EB  1E                bne.s   loc_FFF617F1  ; XREF OUT: 0xFFF617F1:loc_FFF617F1
  FFF617EC  6104              cmp     #0, r4
  FFF617EE  3BAF00            bne.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
loc_FFF617F1:
  ; XREF IN: 0xFFF617EB(Code_Near_Jump)
  FFF617F1  B2E5              movu.b  0Ah[r6], r5
  FFF617F3  75554E            cmp     #4Eh, r5 ; 'N'
  FFF617F6  17                beq.s   loc_FFF617FD  ; XREF OUT: 0xFFF617FD:loc_FFF617FD
  FFF617F7  755553            cmp     #53h, r5 ; 'S'
  FFF617FA  3BA300            bne.w   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
loc_FFF617FD:
  ; XREF IN: 0xFFF617F6(Code_Near_Jump)
  FFF617FD  EF01              mov.l   sp, r1
  FFF617FF  71620C            add     #0Ch, r6, r2
  FFF61802  6633              mov.l   #3, r3
  FFF61804  7F8F              smovf
  FFF61806  6633              mov.l   #3, r3
  FFF61808  EF04              mov.l   sp, r4
loc_FFF6180A:
  ; XREF IN: 0xFFF61817(Code_Near_Jump)
  FFF6180A  5845              movu.b  [r4], r5
  FFF6180C  755520            cmp     #20h, r5 ; ' '
  FFF6180F  1C                bne.s   loc_FFF61813  ; XREF OUT: 0xFFF61813:loc_FFF61813
  FFF61810  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF61813:
  ; XREF IN: 0xFFF6180F(Code_Near_Jump)
  FFF61813  6214              add     #1, r4
  FFF61815  6013              sub     #1, r3
  FFF61817  21F3              bne.b   loc_FFF6180A  ; XREF OUT: 0xFFF6180A:loc_FFF6180A
  FFF61819  EF01              mov.l   sp, r1
  FFF6181B  6632              mov.l   #3, r2
  FFF6181D  055396FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF61821  6101              cmp     #0, r1
  FFF61823  207A              beq.b   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF61825  5805              movu.b  4+var_4[sp], r5
  FFF61827  B00C              movu.b  4+var_3[sp], r4
  FFF61829  7153D0            add     #-30h, r5, r3
  FFF6182C  7145D0            add     #-30h, r4, r5
  FFF6182F  751364            mul     #64h, r3 ; 'd'
  FFF61832  63A5              mul     #0Ah, r5
  FFF61834  4B53              add     r5, r3
  FFF61836  B085              movu.b  4+var_2[sp], r5
  FFF61838  7155D0            add     #-30h, r5, r5
  FFF6183B  4B53              add     r5, r3
  FFF6183D  5F37              movu.w  r3, r7
  FFF6183F  7557B4            cmp     #-4Ch, r7
  FFF61842  2A5B              bgt.b   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF61844  716110            add     #10h, r6, r1
  FFF61847  6622              mov.l   #2, r2
  FFF61849  052796FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6184D  6101              cmp     #0, r1
  FFF6184F  204E              beq.b   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF61851  716113            add     #13h, r6, r1
  FFF61854  6632              mov.l   #3, r2
  FFF61856  051A96FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF6185A  6101              cmp     #0, r1
  FFF6185C  2041              beq.b   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF6185E  B465              movu.b  10h[r6], r5
  FFF61860  B46C              movu.b  11h[r6], r4
  FFF61862  76151027          mul     #2710h, r5
  FFF61866  7614E803          mul     #3E8h, r4
  FFF6186A  4B45              add     r4, r5
  FFF6186C  B4EC              movu.b  13h[r6], r4
  FFF6186E  751464            mul     #64h, r4 ; 'd'
  FFF61871  4B45              add     r4, r5
  FFF61873  B564              movu.b  14h[r6], r4
  FFF61875  63A4              mul     #0Ah, r4
  FFF61877  4B45              add     r4, r5
  FFF61879  7355E0DCF7        add     #-82320h, r5, r5
  FFF6187E  496515            add     15h[r6], r5
  FFF61881  7154D0            add     #-30h, r5, r4
  FFF61884  77045FEA00        cmp     #0EA5Fh, r4
  FFF61889  2414              bgtu.b  loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
  FFF6188B  7557B4            cmp     #-4Ch, r7
  FFF6188E  1D                bne.s   loc_FFF61893  ; XREF OUT: 0xFFF61893:loc_FFF61893
  FFF6188F  6104              cmp     #0, r4
  FFF61891  210C              bne.b   loc_FFF6189D  ; XREF OUT: 0xFFF6189D:loc_FFF6189D
loc_FFF61893:
  ; XREF IN: 0xFFF6188E(Code_Near_Jump)
  FFF61893  B5ED              movu.b  17h[r6], r5
  FFF61895  755545            cmp     #45h, r5 ; 'E'
  FFF61898  17                beq.s   loc_FFF6189F  ; XREF OUT: 0xFFF6189F:loc_FFF6189F
  FFF61899  755557            cmp     #57h, r5 ; 'W'
  FFF6189C  13                beq.s   loc_FFF6189F  ; XREF OUT: 0xFFF6189F:loc_FFF6189F
loc_FFF6189D:
  ; XREF IN: 0xFFF61781(Code_Near_Jump), 0xFFF61799(Code_Near_Jump), 0xFFF617A7(Code_Near_Jump), 0xFFF617B5(Code_Near_Jump), 0xFFF617E5(Code_Near_Jump), 0xFFF617EE(Code_Near_Jump), 0xFFF617FA(Code_Near_Jump), 0xFFF61823(Code_Near_Jump), ... (+5)
  FFF6189D  2E34              bra.b   loc_FFF618D1  ; XREF OUT: 0xFFF618D1:loc_FFF618D1
loc_FFF6189F:
  ; XREF IN: 0xFFF61898(Code_Near_Jump), 0xFFF6189C(Code_Near_Jump)
  FFF6189F  754318            mov.l   #18h, r3
  FFF618A2  EF81              mov.l   r8, r1
  FFF618A4  EF62              mov.l   r6, r2
  FFF618A6  7F8F              smovf
  FFF618A8  6623              mov.l   #2, r3
  FFF618AA  EF84              mov.l   r8, r4
loc_FFF618AC:
  ; XREF IN: 0xFFF618B9(Code_Near_Jump)
  FFF618AC  5845              movu.b  [r4], r5
  FFF618AE  755520            cmp     #20h, r5 ; ' '
  FFF618B1  1C                bne.s   loc_FFF618B5  ; XREF OUT: 0xFFF618B5:loc_FFF618B5
  FFF618B2  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF618B5:
  ; XREF IN: 0xFFF618B1(Code_Near_Jump)
  FFF618B5  6214              add     #1, r4
  FFF618B7  6013              sub     #1, r3
  FFF618B9  21F3              bne.b   loc_FFF618AC  ; XREF OUT: 0xFFF618AC:loc_FFF618AC
  FFF618BB  6633              mov.l   #3, r3
  FFF618BD  71840C            add     #0Ch, r8, r4
loc_FFF618C0:
  ; XREF IN: 0xFFF618CD(Code_Near_Jump)
  FFF618C0  5845              movu.b  [r4], r5
  FFF618C2  755520            cmp     #20h, r5 ; ' '
  FFF618C5  1C                bne.s   loc_FFF618C9  ; XREF OUT: 0xFFF618C9:loc_FFF618C9
  FFF618C6  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF618C9:
  ; XREF IN: 0xFFF618C5(Code_Near_Jump)
  FFF618C9  6214              add     #1, r4
  FFF618CB  6013              sub     #1, r3
  FFF618CD  21F3              bne.b   loc_FFF618C0  ; XREF OUT: 0xFFF618C0:loc_FFF618C0
  FFF618CF  2E12              bra.b   loc_FFF618E1  ; XREF OUT: 0xFFF618E1:loc_FFF618E1
loc_FFF618D1:
  ; XREF IN: 0xFFF6175F(Code_Near_Jump), 0xFFF6189D(Code_Near_Jump)
  FFF618D1  FB2295CEF9FF      mov.l   #asc_FFF9CE95, r2; "--.--.---'- ---.--.---'-"  ; XREF OUT: 0xFFF9CE95:asc_FFF9CE95
  FFF618D7  754318            mov.l   #18h, r3
  FFF618DA  EF81              mov.l   r8, r1
  FFF618DC  7F8F              smovf
  FFF618DE  3F6804            rtsd    #10h, r6-r8
loc_FFF618E1:
  ; XREF IN: 0xFFF618CF(Code_Near_Jump)
  FFF618E1  3F6804            rtsd    #10h, r6-r8
