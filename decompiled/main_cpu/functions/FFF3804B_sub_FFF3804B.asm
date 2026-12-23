; ============================================================================
; Function: sub_FFF3804B
; Address:  0xFFF3804B - 0xFFF380F5 (size=170 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B780 (sub_FFF4B780) [Code_Near_Call]
; ============================================================================

sub_FFF3804B:
  ; XREF IN: 0xFFF802F4(Data_Offset)
  FFF3804B  6E6C              pushm   r6-r12
  FFF3804D  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38053  5845              movu.b  [r4], r5
  FFF38055  FBA204FEF7FF      mov.l   #unk_FFF7FE04, r10  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF3805B  751530            mul     #30h, r5 ; '0'
  FFF3805E  4B5A              add     r5, r10
  FFF38060  05203701          bsr.a   sub_FFF4B780  ; XREF OUT: 0xFFF4B780:sub_FFF4B780
  FFF38064  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3806A  594C02            movu.b  2[r4], r12
  FFF3806D  EF1B              mov.l   r1, r11
  FFF3806F  FB92B0070000      mov.l   #byte_7B0, r9  ; XREF OUT: 0x000007B0:byte_7B0
  FFF38075  6607              mov.l   #0, r7
loc_FFF38077:
  ; XREF IN: 0xFFF380A7(Code_Near_Jump)
  FFF38077  6606              mov.l   #0, r6
  FFF38079  6608              mov.l   #0, r8
loc_FFF3807B:
  ; XREF IN: 0xFFF380A1(Code_Near_Jump)
  FFF3807B  5B77              movu.b  r7, r7
  FFF3807D  45A701            cmp     1[r10], r7
  FFF38080  2B0A              ble.b   loc_FFF3808A  ; XREF OUT: 0xFFF3808A:loc_FFF3808A
  FFF38082  7545FF            mov.l   #-1, r5
  FFF38085  FE0695            mov.b   r5, [r6, r9]
  FFF38088  2E0F              bra.b   loc_FFF38097  ; XREF OUT: 0xFFF38097:loc_FFF38097
loc_FFF3808A:
  ; XREF IN: 0xFFF38080(Code_Near_Jump)
  FFF3808A  EDA505            mov.l   14h[r10], r5
  FFF3808D  EF71              mov.l   r7, r1
  FFF3808F  7F15              jsr     r5
  FFF38091  6101              cmp     #0, r1
  FFF38093  1A                bne.s   loc_FFF3809D  ; XREF OUT: 0xFFF3809D:loc_FFF3809D
  FFF38094  FE0697            mov.b   r7, [r6, r9]
loc_FFF38097:
  ; XREF IN: 0xFFF38088(Code_Near_Jump)
  FFF38097  6216              add     #1, r6
  FFF38099  5B66              movu.b  r6, r6
  FFF3809B  EF68              mov.l   r6, r8
loc_FFF3809D:
  ; XREF IN: 0xFFF38093(Code_Near_Jump)
  FFF3809D  6217              add     #1, r7
  FFF3809F  6148              cmp     #4, r8
  FFF380A1  29DA              blt.b   loc_FFF3807B  ; XREF OUT: 0xFFF3807B:loc_FFF3807B
  FFF380A3  5B77              movu.b  r7, r7
  FFF380A5  47C7              cmp     r12, r7
  FFF380A7  2BD0              ble.b   loc_FFF38077  ; XREF OUT: 0xFFF38077:loc_FFF38077
  FFF380A9  71B61C            add     #1Ch, r11, r6
  FFF380AC  664A              mov.l   #4, r10
  FFF380AE  FB8234080000      mov.l   #byte_834, r8  ; XREF OUT: 0x00000834:byte_834
  FFF380B4  FB72B4070000      mov.l   #byte_7B4, r7  ; XREF OUT: 0x000007B4:byte_7B4
loc_FFF380BA:
  ; XREF IN: 0xFFF380F0(Code_Near_Jump)
  FFF380BA  EF71              mov.l   r7, r1
  FFF380BC  754318            mov.l   #18h, r3
  FFF380BF  754220            mov.l   #20h, r2 ; ' '
  FFF380C2  7F88              sstr.b
  FFF380C4  F88400            mov.b   #0, [r8]
  FFF380C7  5895              movu.b  [r9], r5
  FFF380C9  6105              cmp     #0, r5
  FFF380CB  17                beq.s   loc_FFF380D2  ; XREF OUT: 0xFFF380D2:loc_FFF380D2
  FFF380CC  6115              cmp     #1, r5
  FFF380CE  200E              beq.b   loc_FFF380DC  ; XREF OUT: 0xFFF380DC:loc_FFF380DC
  FFF380D0  2E17              bra.b   loc_FFF380E7  ; XREF OUT: 0xFFF380E7:loc_FFF380E7
loc_FFF380D2:
  ; XREF IN: 0xFFF380CB(Code_Near_Jump)
  FFF380D2  EF71              mov.l   r7, r1
  FFF380D4  6683              mov.l   #8, r3
  FFF380D6  EFB2              mov.l   r11, r2
  FFF380D8  7F8F              smovf
  FFF380DA  2E0D              bra.b   loc_FFF380E7  ; XREF OUT: 0xFFF380E7:loc_FFF380E7
loc_FFF380DC:
  ; XREF IN: 0xFFF380CE(Code_Near_Jump)
  FFF380DC  EF71              mov.l   r7, r1
  FFF380DE  6683              mov.l   #8, r3
  FFF380E0  EF62              mov.l   r6, r2
  FFF380E2  7F8F              smovf
  FFF380E4  F88401            mov.b   #1, [r8]
loc_FFF380E7:
  ; XREF IN: 0xFFF380D0(Code_Near_Jump), 0xFFF380DA(Code_Near_Jump)
  FFF380E7  717718            add     #18h, r7, r7
  FFF380EA  6218              add     #1, r8
  FFF380EC  6219              add     #1, r9
  FFF380EE  601A              sub     #1, r10
  FFF380F0  21CA              bne.b   loc_FFF380BA  ; XREF OUT: 0xFFF380BA:loc_FFF380BA
  FFF380F2  3F6C07            rtsd    #1Ch, r6-r12
