; ============================================================================
; Function: sub_FFF3D7FE
; Address:  0xFFF3D7FE - 0xFFF3D89B (size=157 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D762 (sub_FFF3D6F5) [Code_Near_Call]
; ============================================================================

sub_FFF3D7FE:
  ; XREF IN: 0xFFF3D762(Code_Near_Call)
  FFF3D7FE  FB22B2360000      mov.l   #byte_36B2, r2  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D804  5824              movu.b  [r2], r4
  FFF3D806  6601              mov.l   #0, r1
  FFF3D808  6114              cmp     #1, r4
  FFF3D80A  3A8B00            beq.w   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D80D  6124              cmp     #2, r4
  FFF3D80F  3A8600            beq.w   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D812  B02D              movu.b  1[r2], r5
  FFF3D814  6115              cmp     #1, r5
  FFF3D816  3A7F00            beq.w   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D819  6125              cmp     #2, r5
  FFF3D81B  207A              beq.b   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D81D  B0A3              movu.b  2[r2], r3
  FFF3D81F  6113              cmp     #1, r3
  FFF3D821  2074              beq.b   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D823  6123              cmp     #2, r3
  FFF3D825  2070              beq.b   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D827  592532            movu.b  32h[r2], r5
  FFF3D82A  6105              cmp     #0, r5
  FFF3D82C  12                beq.s   loc_FFF3D836  ; XREF OUT: 0xFFF3D836:loc_FFF3D836
  FFF3D82D  F9243200          mov.b   #0, 32h[r2]
  FFF3D831  7541A4            mov.l   #-5Ch, r1
  FFF3D834  2E64              bra.b   loc_FFF3D898  ; XREF OUT: 0xFFF3D898:loc_FFF3D898
loc_FFF3D836:
  ; XREF IN: 0xFFF3D82C(Code_Near_Jump)
  FFF3D836  FBF23FD90000      mov.l   #byte_D93F, r15  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3D83C  58F5              movu.b  [r15], r5
  FFF3D83E  6105              cmp     #0, r5
  FFF3D840  2119              bne.b   loc_FFF3D859  ; XREF OUT: 0xFFF3D859:loc_FFF3D859
  FFF3D842  6104              cmp     #0, r4
  FFF3D844  2015              beq.b   loc_FFF3D859  ; XREF OUT: 0xFFF3D859:loc_FFF3D859
  FFF3D846  59252E            movu.b  2Eh[r2], r5
  FFF3D849  FB42E8CCF8FF      mov.l   #unk_FFF8CCE8, r4  ; XREF OUT: 0xFFF8CCE8:unk_FFF8CCE8
  FFF3D84F  6C15              shll    #1, r5
  FFF3D851  492530            add     30h[r2], r5
  FFF3D854  FED541            movu.w  [r5, r4], r1
  FFF3D857  2E41              bra.b   loc_FFF3D898  ; XREF OUT: 0xFFF3D898:loc_FFF3D898
loc_FFF3D859:
  ; XREF IN: 0xFFF3D840(Code_Near_Jump), 0xFFF3D844(Code_Near_Jump)
  FFF3D859  712401            add     #1, r2, r4
  FFF3D85C  FEC345            movu.b  [r3, r4], r5
  FFF3D85F  7555BF            cmp     #-41h, r5
  FFF3D862  2033              beq.b   loc_FFF3D895  ; XREF OUT: 0xFFF3D895:loc_FFF3D895
  FFF3D864  592533            movu.b  33h[r2], r5
  FFF3D867  592330            movu.b  30h[r2], r3
  FFF3D86A  6105              cmp     #0, r5
  FFF3D86C  200F              beq.b   loc_FFF3D87B  ; XREF OUT: 0xFFF3D87B:loc_FFF3D87B
  FFF3D86E  FB52F0CCF8FF      mov.l   #unk_FFF8CCF0, r5  ; XREF OUT: 0xFFF8CCF0:unk_FFF8CCF0
  FFF3D874  FED351            movu.w  [r3, r5], r1
  FFF3D877  F9243300          mov.b   #0, 33h[r2]
loc_FFF3D87B:
  ; XREF IN: 0xFFF3D86C(Code_Near_Jump)
  FFF3D87B  59252E            movu.b  2Eh[r2], r5
  FFF3D87E  59242F            movu.b  2Fh[r2], r4
  FFF3D881  6C15              shll    #1, r5
  FFF3D883  6C24              shll    #2, r4
  FFF3D885  4B35              add     r3, r5
  FFF3D887  FBF2F4CCF8FF      mov.l   #unk_FFF8CCF4, r15  ; XREF OUT: 0xFFF8CCF4:unk_FFF8CCF4
  FFF3D88D  4B54              add     r5, r4
  FFF3D88F  FED4F5            movu.w  [r4, r15], r5
  FFF3D892  4B51              add     r5, r1
  FFF3D894  0C                bra.s   loc_FFF3D898  ; XREF OUT: 0xFFF3D898:loc_FFF3D898
loc_FFF3D895:
  ; XREF IN: 0xFFF3D80A(Code_Near_Jump), 0xFFF3D80F(Code_Near_Jump), 0xFFF3D816(Code_Near_Jump), 0xFFF3D81B(Code_Near_Jump), 0xFFF3D821(Code_Near_Jump), 0xFFF3D825(Code_Near_Jump), 0xFFF3D862(Code_Near_Jump)
  FFF3D895  754196            mov.l   #-6Ah, r1
loc_FFF3D898:
  ; XREF IN: 0xFFF3D834(Code_Near_Jump), 0xFFF3D857(Code_Near_Jump), 0xFFF3D894(Code_Near_Jump)
  FFF3D898  5F11              movu.w  r1, r1
  FFF3D89A  02                rts
