; ============================================================================
; Function: sub_FFF268D9
; Address:  0xFFF268D9 - 0xFFF26956 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28A8B (sub_FFF288CC) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF37575 (sub_FFF37575) [Code_Near_Call]
;   -> 0xFFF3BE02 (sub_FFF3BE02) [Code_Near_Call]
;   -> 0xFFF145D5 (sub_FFF145D5) [Code_Near_Call]
;   -> 0xFFF14A1F (sub_FFF14A1F) [Code_Near_Call]
;   -> 0xFFF14968 (sub_FFF14968) [Code_Near_Call]
;   -> 0xFFF3324E (sub_FFF3324E) [Code_Near_Call]
;   -> 0xFFF33682 (sub_FFF33682) [Code_Near_Call]
; ============================================================================

sub_FFF268D9:
  ; XREF IN: 0xFFF28A8B(Code_Near_Call)
  FFF268D9  7EA6              push.l  r6
  FFF268DB  05F20501          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF268DF  6606              mov.l   #0, r6
  FFF268E1  6101              cmp     #0, r1
  FFF268E3  11                beq.s   loc_FFF268EC  ; XREF OUT: 0xFFF268EC:loc_FFF268EC
  FFF268E4  6616              mov.l   #1, r6
  FFF268E6  058F0C01          bsr.a   sub_FFF37575  ; XREF OUT: 0xFFF37575:sub_FFF37575
  FFF268EA  2E5F              bra.b   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF268EC:
  ; XREF IN: 0xFFF268E3(Code_Near_Jump)
  FFF268EC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF268F2  B959              movu.w  0Ah[r5], r1
  FFF268F4  050E5501          bsr.a   sub_FFF3BE02  ; XREF OUT: 0xFFF3BE02:sub_FFF3BE02
  FFF268F8  6101              cmp     #0, r1
  FFF268FA  2034              beq.b   loc_FFF2692E  ; XREF OUT: 0xFFF2692E:loc_FFF2692E
  FFF268FC  FB42E8050000      mov.l   #byte_5E8, r4  ; XREF OUT: 0x000005E8:byte_5E8
  FFF26902  B44D              movu.b  11h[r4], r5
  FFF26904  6105              cmp     #0, r5
  FFF26906  11                beq.s   loc_FFF2690F  ; XREF OUT: 0xFFF2690F:loc_FFF2690F
  FFF26907  6636              mov.l   #3, r6
  FFF26909  05CCDCFE          bsr.a   sub_FFF145D5  ; XREF OUT: 0xFFF145D5:sub_FFF145D5
  FFF2690D  2E3C              bra.b   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF2690F:
  ; XREF IN: 0xFFF26906(Code_Near_Jump)
  FFF2690F  5845              movu.b  [r4], r5
  FFF26911  6155              cmp     #5, r5
  FFF26913  19                bne.s   loc_FFF2691C  ; XREF OUT: 0xFFF2691C:loc_FFF2691C
  FFF26914  6646              mov.l   #4, r6
  FFF26916  0509E1FE          bsr.a   sub_FFF14A1F  ; XREF OUT: 0xFFF14A1F:sub_FFF14A1F
  FFF2691A  2E2F              bra.b   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF2691C:
  ; XREF IN: 0xFFF26913(Code_Near_Jump)
  FFF2691C  6125              cmp     #2, r5
  FFF2691E  10                beq.s   loc_FFF26926  ; XREF OUT: 0xFFF26926:loc_FFF26926
  FFF2691F  6135              cmp     #3, r5
  FFF26921  15                beq.s   loc_FFF26926  ; XREF OUT: 0xFFF26926:loc_FFF26926
  FFF26922  6145              cmp     #4, r5
  FFF26924  2125              bne.b   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF26926:
  ; XREF IN: 0xFFF2691E(Code_Near_Jump), 0xFFF26921(Code_Near_Jump)
  FFF26926  6626              mov.l   #2, r6
  FFF26928  0540E0FE          bsr.a   sub_FFF14968  ; XREF OUT: 0xFFF14968:sub_FFF14968
  FFF2692C  2E1D              bra.b   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF2692E:
  ; XREF IN: 0xFFF268FA(Code_Near_Jump)
  FFF2692E  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF26934  5845              movu.b  [r4], r5
  FFF26936  6115              cmp     #1, r5
  FFF26938  18                bne.s   loc_FFF26940  ; XREF OUT: 0xFFF26940:loc_FFF26940
  FFF26939  6656              mov.l   #5, r6
  FFF2693B  0513C900          bsr.a   sub_FFF3324E  ; XREF OUT: 0xFFF3324E:sub_FFF3324E
  FFF2693F  0A                bra.s   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
loc_FFF26940:
  ; XREF IN: 0xFFF26938(Code_Near_Jump)
  FFF26940  6125              cmp     #2, r5
  FFF26942  1F                bne.s   loc_FFF26949  ; XREF OUT: 0xFFF26949:loc_FFF26949
  FFF26943  6656              mov.l   #5, r6
  FFF26945  053DCD00          bsr.a   sub_FFF33682  ; XREF OUT: 0xFFF33682:sub_FFF33682
loc_FFF26949:
  ; XREF IN: 0xFFF268EA(Code_Near_Jump), 0xFFF2690D(Code_Near_Jump), 0xFFF2691A(Code_Near_Jump), 0xFFF26924(Code_Near_Jump), 0xFFF2692C(Code_Near_Jump), 0xFFF2693F(Code_Near_Jump), 0xFFF26942(Code_Near_Jump)
  FFF26949  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2694F  CB564A02          mov.b   r6, 24Ah[r5]
  FFF26953  3F6601            rtsd    #4, r6-r6
