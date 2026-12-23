; ============================================================================
; Function: sub_FFF268CD
; Address:  0xFFF268CD - 0xFFF268D9 (size=163 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28A8E (sub_FFF288CC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
;   -> 0xFFF123AE (sub_FFF123AE) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF268CD..0xFFF268D9 ---
sub_FFF268CD:
  ; XREF IN: 0xFFF28A8E(Code_Near_Call)
  FFF268CD  05F3A5FE          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF268D1  6101              cmp     #0, r1
  FFF268D3  15                beq.s   loc_FFF268D8  ; XREF OUT: 0xFFF268D8:loc_FFF268D8
  FFF268D4  041AA9FE          bra.a   loc_FFF111EE  ; XREF OUT: 0xFFF111EE:loc_FFF111EE
loc_FFF268D8:
  ; XREF IN: 0xFFF268D3(Code_Near_Jump)
  FFF268D8  02                rts
; --- Chunk 0xFFF111EE..0xFFF11285 ---
loc_FFF111EE:
  ; XREF IN: 0xFFF268D4(Code_Near_Jump)
  FFF111EE  7EA6              push.l  r6
  FFF111F0  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF111F6  5854              movu.b  [r5], r4
  FFF111F8  FBF2DCDEF7FF      mov.l   #unk_FFF7DEDC, r15  ; XREF OUT: 0xFFF7DEDC:unk_FFF7DEDC
  FFF111FE  6C44              shll    #4, r4
  FFF11200  71F506            add     #6, r15, r5
  FFF11203  FEC456            movu.b  [r4, r5], r6
  FFF11206  75561D            cmp     #1Dh, r6
  FFF11209  2A06              bgt.b   loc_FFF1120F  ; XREF OUT: 0xFFF1120F:loc_FFF1120F
  FFF1120B  6615              mov.l   #1, r5
  FFF1120D  2E3E              bra.b   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
loc_FFF1120F:
  ; XREF IN: 0xFFF11209(Code_Near_Jump)
  FFF1120F  75564F            cmp     #4Fh, r6 ; 'O'
  FFF11212  2A2A              bgt.b   loc_FFF1123C  ; XREF OUT: 0xFFF1123C:loc_FFF1123C
  FFF11214  FB2210040000      mov.l   #byte_410, r2  ; XREF OUT: 0x00000410:byte_410
  FFF1121A  5824              movu.b  [r2], r4
  FFF1121C  6C44              shll    #4, r4
  FFF1121E  4B4F              add     r4, r15
  FFF11220  58F4              movu.b  [r15], r4
  FFF11222  FD8645            shlr    #6, r4, r5
  FFF11225  5B55              movu.b  r5, r5
  FFF11227  6115              cmp     #1, r5
  FFF11229  1D                bne.s   loc_FFF1122E  ; XREF OUT: 0xFFF1122E:loc_FFF1122E
  FFF1122A  6625              mov.l   #2, r5
  FFF1122C  2E1F              bra.b   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
loc_FFF1122E:
  ; XREF IN: 0xFFF11229(Code_Near_Jump)
  FFF1122E  6864              shlr    #6, r4
  FFF11230  5B44              movu.b  r4, r4
  FFF11232  6645              mov.l   #4, r5
  FFF11234  6124              cmp     #2, r4
  FFF11236  2115              bne.b   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
  FFF11238  6635              mov.l   #3, r5
  FFF1123A  2E11              bra.b   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
loc_FFF1123C:
  ; XREF IN: 0xFFF11212(Code_Near_Jump)
  FFF1123C  6655              mov.l   #5, r5
  FFF1123E  755653            cmp     #53h, r6 ; 'S'
  FFF11241  2B0A              ble.b   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
  FFF11243  6675              mov.l   #7, r5
  FFF11245  755654            cmp     #54h, r6 ; 'T'
  FFF11248  1B                bne.s   loc_FFF1124B  ; XREF OUT: 0xFFF1124B:loc_FFF1124B
  FFF11249  6665              mov.l   #6, r5
loc_FFF1124B:
  ; XREF IN: 0xFFF1120D(Code_Near_Jump), 0xFFF1122C(Code_Near_Jump), 0xFFF11236(Code_Near_Jump), 0xFFF1123A(Code_Near_Jump), 0xFFF11241(Code_Near_Jump), 0xFFF11248(Code_Near_Jump)
  FFF1124B  FB420CB50000      mov.l   #byte_B50C, r4  ; XREF OUT: 0x0000B50C:byte_B50C
  FFF11251  C345              mov.b   r5, [r4]
  FFF11253  804E              mov.b   r6, 1[r4]
  FFF11255  FB220EB50000      mov.l   #byte_B50E, r2  ; XREF OUT: 0x0000B50E:byte_B50E
  FFF1125B  6631              mov.l   #3, r1
  FFF1125D  05C23D01          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF11261  FB2210040000      mov.l   #byte_410, r2  ; XREF OUT: 0x00000410:byte_410
  FFF11267  5824              movu.b  [r2], r4
  FFF11269  FBF2E4DEF7FF      mov.l   #unk_FFF7DEE4, r15  ; XREF OUT: 0xFFF7DEE4:unk_FFF7DEE4
  FFF1126F  6C44              shll    #4, r4
  FFF11271  4B4F              add     r4, r15
  FFF11273  ECF4              mov.l   [r15], r4
  FFF11275  6104              cmp     #0, r4
  FFF11277  13                beq.s   loc_FFF1127A  ; XREF OUT: 0xFFF1127A:loc_FFF1127A
  FFF11278  7F14              jsr     r4
loc_FFF1127A:
  ; XREF IN: 0xFFF11277(Code_Near_Jump)
  FFF1127A  755655            cmp     #55h, r6 ; 'U'
  FFF1127D  1D                bne.s   loc_FFF11282  ; XREF OUT: 0xFFF11282:loc_FFF11282
  FFF1127E  05301100          bsr.a   sub_FFF123AE  ; XREF OUT: 0xFFF123AE:sub_FFF123AE
loc_FFF11282:
  ; XREF IN: 0xFFF1127D(Code_Near_Jump)
  FFF11282  3F6601            rtsd    #4, r6-r6
