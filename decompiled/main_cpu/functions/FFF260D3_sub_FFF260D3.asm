; ============================================================================
; Function: sub_FFF260D3
; Address:  0xFFF260D3 - 0xFFF26150 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26694 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54D60 (sub_FFF54D60) [Code_Near_Call]
; ============================================================================

sub_FFF260D3:
  ; XREF IN: 0xFFF26694(Code_Near_Call)
  FFF260D3  6E68              pushm   r6-r8
  FFF260D5  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF260DB  594599            movu.b  99h[r4], r5
  FFF260DE  6606              mov.l   #0, r6
  FFF260E0  EF18              mov.l   r1, r8
  FFF260E2  EF67              mov.l   r6, r7
  FFF260E4  6105              cmp     #0, r5
  FFF260E6  2023              beq.b   loc_FFF26109  ; XREF OUT: 0xFFF26109:loc_FFF26109
  FFF260E8  FB4229DD0000      mov.l   #byte_DD29, r4  ; XREF OUT: 0x0000DD29:byte_DD29
  FFF260EE  5845              movu.b  [r4], r5
  FFF260F0  6115              cmp     #1, r5
  FFF260F2  2117              bne.b   loc_FFF26109  ; XREF OUT: 0xFFF26109:loc_FFF26109
  FFF260F4  FB5227DD0000      mov.l   #byte_DD27, r5  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF260FA  B05D              movu.b  1[r5], r5
  FFF260FC  6636              mov.l   #3, r6
  FFF260FE  6115              cmp     #1, r5
  FFF26100  11                beq.s   loc_FFF26109  ; XREF OUT: 0xFFF26109:loc_FFF26109
  FFF26101  FB5201AF0000      mov.l   #byte_AF01, r5  ; XREF OUT: 0x0000AF01:byte_AF01
  FFF26107  5856              movu.b  [r5], r6
loc_FFF26109:
  ; XREF IN: 0xFFF260E6(Code_Near_Jump), 0xFFF260F2(Code_Near_Jump), 0xFFF26100(Code_Near_Jump)
  FFF26109  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF2610F  5A45F209          movu.b  9F2h[r4], r5
  FFF26113  6105              cmp     #0, r5
  FFF26115  2017              beq.b   loc_FFF2612C  ; XREF OUT: 0xFFF2612C:loc_FFF2612C
  FFF26117  0549EC02          bsr.a   sub_FFF54D60  ; XREF OUT: 0xFFF54D60:sub_FFF54D60
  FFF2611B  6617              mov.l   #1, r7
  FFF2611D  6101              cmp     #0, r1
  FFF2611F  200D              beq.b   loc_FFF2612C  ; XREF OUT: 0xFFF2612C:loc_FFF2612C
  FFF26121  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF26127  F457              btst    #7, [r5].b
  FFF26129  1B                bne.s   loc_FFF2612C  ; XREF OUT: 0xFFF2612C:loc_FFF2612C
  FFF2612A  6607              mov.l   #0, r7
loc_FFF2612C:
  ; XREF IN: 0xFFF26115(Code_Near_Jump), 0xFFF2611F(Code_Near_Jump), 0xFFF26129(Code_Near_Jump)
  FFF2612C  5B88              movu.b  r8, r8
  FFF2612E  6108              cmp     #0, r8
  FFF26130  2002              beq.b   loc_FFF26132  ; XREF OUT: 0xFFF26132:loc_FFF26132
loc_FFF26132:
  ; XREF IN: 0xFFF26130(Code_Near_Jump)
  FFF26132  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF26138  593428            movu.b  28h[r3], r4
  FFF2613B  6436              and     #3, r6
  FFF2613D  75243F            and     #3Fh, r4 ; '?'
  FFF26140  6C66              shll    #6, r6
  FFF26142  5764              or      r6, r4
  FFF26144  C73428            mov.b   r4, 28h[r3]
  FFF26147  7C07              btst    #0, r7
  FFF26149  FCF53228          bmgeu   #5, 28h[r3].b
  FFF2614D  3F6803            rtsd    #0Ch, r6-r8
