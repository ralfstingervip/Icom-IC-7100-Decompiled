; ============================================================================
; Function: sub_FFF024D5
; Address:  0xFFF024D5 - 0xFFF025EC (size=279 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF36527 (sub_FFF3651D) [Code_Near_Call]
;   <- 0xFFF3654B (sub_FFF3653D) [Code_Near_Call]
;   <- 0xFFF36555 (sub_FFF3653D) [Code_Near_Call]
;   <- 0xFFF3655B (sub_FFF3653D) [Code_Near_Call]
;   <- 0xFFF3657F (sub_FFF36573) [Code_Near_Call]
;   <- 0xFFF3658D (sub_FFF36573) [Code_Near_Call]
; ============================================================================

sub_FFF024D5:
  ; XREF IN: 0xFFF36527(Code_Near_Call), 0xFFF3654B(Code_Near_Call), 0xFFF36555(Code_Near_Call), 0xFFF3655B(Code_Near_Call), 0xFFF3657F(Code_Near_Call), 0xFFF3658D(Code_Near_Call)
  FFF024D5  6E25              pushm   r2-r5
  FFF024D7  7FB8              clrpsw  i
loc_FFF024D9:
  ; XREF IN: 0xFFF024DE(Code_Near_Jump)
  FFF024D9  FD6A03            mvfc    psw, r3
  FFF024DC  7D03              btst    #10h, r3
  FFF024DE  21FB              bne.b   loc_FFF024D9  ; XREF OUT: 0xFFF024D9:loc_FFF024D9
  FFF024E0  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF024E5  5842              movu.b  [r4], r2
  FFF024E7  7C71              btst    #7, r1
  FFF024E9  FDE122            bmgeu   #1, r2
  FFF024EC  7A02              bclr    #0, r2
  FFF024EE  C342              mov.b   r2, [r4]
  FFF024F0  6C11              shll    #1, r1
  FFF024F2  7802              bset    #0, r2
  FFF024F4  03                nop
  FFF024F5  03                nop
  FFF024F6  03                nop
  FFF024F7  03                nop
  FFF024F8  03                nop
  FFF024F9  03                nop
  FFF024FA  03                nop
  FFF024FB  03                nop
  FFF024FC  03                nop
  FFF024FD  C342              mov.b   r2, [r4]
  FFF024FF  03                nop
  FFF02500  03                nop
  FFF02501  03                nop
  FFF02502  03                nop
  FFF02503  03                nop
  FFF02504  03                nop
  FFF02505  03                nop
  FFF02506  03                nop
  FFF02507  7C71              btst    #7, r1
  FFF02509  FDE122            bmgeu   #1, r2
  FFF0250C  7A02              bclr    #0, r2
  FFF0250E  C342              mov.b   r2, [r4]
  FFF02510  6C11              shll    #1, r1
  FFF02512  7802              bset    #0, r2
  FFF02514  03                nop
  FFF02515  03                nop
  FFF02516  03                nop
  FFF02517  03                nop
  FFF02518  03                nop
  FFF02519  03                nop
  FFF0251A  03                nop
  FFF0251B  03                nop
  FFF0251C  03                nop
  FFF0251D  C342              mov.b   r2, [r4]
  FFF0251F  03                nop
  FFF02520  03                nop
  FFF02521  03                nop
  FFF02522  03                nop
  FFF02523  03                nop
  FFF02524  03                nop
  FFF02525  03                nop
  FFF02526  03                nop
  FFF02527  7C71              btst    #7, r1
  FFF02529  FDE122            bmgeu   #1, r2
  FFF0252C  7A02              bclr    #0, r2
  FFF0252E  C342              mov.b   r2, [r4]
  FFF02530  6C11              shll    #1, r1
  FFF02532  7802              bset    #0, r2
  FFF02534  03                nop
  FFF02535  03                nop
  FFF02536  03                nop
  FFF02537  03                nop
  FFF02538  03                nop
  FFF02539  03                nop
  FFF0253A  03                nop
  FFF0253B  03                nop
  FFF0253C  03                nop
  FFF0253D  C342              mov.b   r2, [r4]
  FFF0253F  03                nop
  FFF02540  03                nop
  FFF02541  03                nop
  FFF02542  03                nop
  FFF02543  03                nop
  FFF02544  03                nop
  FFF02545  03                nop
  FFF02546  03                nop
  FFF02547  7C71              btst    #7, r1
  FFF02549  FDE122            bmgeu   #1, r2
  FFF0254C  7A02              bclr    #0, r2
  FFF0254E  C342              mov.b   r2, [r4]
  FFF02550  6C11              shll    #1, r1
  FFF02552  7802              bset    #0, r2
  FFF02554  03                nop
  FFF02555  03                nop
  FFF02556  03                nop
  FFF02557  03                nop
  FFF02558  03                nop
  FFF02559  03                nop
  FFF0255A  03                nop
  FFF0255B  03                nop
  FFF0255C  03                nop
  FFF0255D  C342              mov.b   r2, [r4]
  FFF0255F  03                nop
  FFF02560  03                nop
  FFF02561  03                nop
  FFF02562  03                nop
  FFF02563  03                nop
  FFF02564  03                nop
  FFF02565  03                nop
  FFF02566  03                nop
  FFF02567  7C71              btst    #7, r1
  FFF02569  FDE122            bmgeu   #1, r2
  FFF0256C  7A02              bclr    #0, r2
  FFF0256E  C342              mov.b   r2, [r4]
  FFF02570  6C11              shll    #1, r1
  FFF02572  7802              bset    #0, r2
  FFF02574  03                nop
  FFF02575  03                nop
  FFF02576  03                nop
  FFF02577  03                nop
  FFF02578  03                nop
  FFF02579  03                nop
  FFF0257A  03                nop
  FFF0257B  03                nop
  FFF0257C  03                nop
  FFF0257D  C342              mov.b   r2, [r4]
  FFF0257F  03                nop
  FFF02580  03                nop
  FFF02581  03                nop
  FFF02582  03                nop
  FFF02583  03                nop
  FFF02584  03                nop
  FFF02585  03                nop
  FFF02586  03                nop
  FFF02587  7C71              btst    #7, r1
  FFF02589  FDE122            bmgeu   #1, r2
  FFF0258C  7A02              bclr    #0, r2
  FFF0258E  C342              mov.b   r2, [r4]
  FFF02590  6C11              shll    #1, r1
  FFF02592  7802              bset    #0, r2
  FFF02594  03                nop
  FFF02595  03                nop
  FFF02596  03                nop
  FFF02597  03                nop
  FFF02598  03                nop
  FFF02599  03                nop
  FFF0259A  03                nop
  FFF0259B  03                nop
  FFF0259C  03                nop
  FFF0259D  C342              mov.b   r2, [r4]
  FFF0259F  03                nop
  FFF025A0  03                nop
  FFF025A1  03                nop
  FFF025A2  03                nop
  FFF025A3  03                nop
  FFF025A4  03                nop
  FFF025A5  03                nop
  FFF025A6  03                nop
  FFF025A7  7C71              btst    #7, r1
  FFF025A9  FDE122            bmgeu   #1, r2
  FFF025AC  7A02              bclr    #0, r2
  FFF025AE  C342              mov.b   r2, [r4]
  FFF025B0  6C11              shll    #1, r1
  FFF025B2  7802              bset    #0, r2
  FFF025B4  03                nop
  FFF025B5  03                nop
  FFF025B6  03                nop
  FFF025B7  03                nop
  FFF025B8  03                nop
  FFF025B9  03                nop
  FFF025BA  03                nop
  FFF025BB  03                nop
  FFF025BC  03                nop
  FFF025BD  C342              mov.b   r2, [r4]
  FFF025BF  03                nop
  FFF025C0  03                nop
  FFF025C1  03                nop
  FFF025C2  03                nop
  FFF025C3  03                nop
  FFF025C4  03                nop
  FFF025C5  03                nop
  FFF025C6  03                nop
  FFF025C7  7C71              btst    #7, r1
  FFF025C9  FDE122            bmgeu   #1, r2
  FFF025CC  7A02              bclr    #0, r2
  FFF025CE  C342              mov.b   r2, [r4]
  FFF025D0  6C11              shll    #1, r1
  FFF025D2  7802              bset    #0, r2
  FFF025D4  03                nop
  FFF025D5  03                nop
  FFF025D6  03                nop
  FFF025D7  03                nop
  FFF025D8  03                nop
  FFF025D9  03                nop
  FFF025DA  03                nop
  FFF025DB  03                nop
  FFF025DC  03                nop
  FFF025DD  C342              mov.b   r2, [r4]
  FFF025DF  03                nop
  FFF025E0  03                nop
  FFF025E1  03                nop
  FFF025E2  03                nop
  FFF025E3  03                nop
  FFF025E4  03                nop
  FFF025E5  03                nop
  FFF025E6  03                nop
  FFF025E7  7FA8              setpsw  i
  FFF025E9  6F25              popm    r2-r5
  FFF025EB  02                rts
