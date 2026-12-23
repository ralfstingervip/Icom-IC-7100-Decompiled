; ============================================================================
; Function: sub_FFF0698B
; Address:  0xFFF0698B - 0xFFF06A43 (size=184 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7AC (sub_FFF1C774) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF29B50 (sub_FFF29B50) [Code_Near_Call]
; ============================================================================

sub_FFF0698B:
  ; XREF IN: 0xFFF1C7AC(Code_Near_Call)
  FFF0698B  6E6D              pushm   r6-r13
  FFF0698D  7100DC            add     #-24h, sp, sp
  FFF06990  6608              mov.l   #0, r8
  FFF06992  718C20            add     #20h, r8, r12 ; ' '
  FFF06995  EFC6              mov.l   r12, r6
  FFF06997  FBD28480F9FF      mov.l   #unk_FFF98084, r13  ; XREF OUT: 0xFFF98084:unk_FFF98084
  FFF0699D  FB72D076F9FF      mov.l   #unk_FFF976D0, r7  ; XREF OUT: 0xFFF976D0:unk_FFF976D0
loc_FFF069A3:
  ; XREF IN: 0xFFF069D4(Code_Near_Jump)
  FFF069A3  EF72              mov.l   r7, r2
  FFF069A5  EF01              mov.l   sp, r1
  FFF069A7  754324            mov.l   #24h, r3 ; '$'
  FFF069AA  7F8F              smovf
  FFF069AC  EF85              mov.l   r8, r5
  FFF069AE  FD748503          div     #3, r5
  FFF069B2  FEC5D1            movu.b  [r5, r13], r1
  FFF069B5  6218              add     #1, r8
  FFF069B7  054C3202          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF069BB  710E0A            add     #24h+var_1A, sp, r14
  FFF069BE  E3E1              mov.l   r1, [r14]
  FFF069C0  EF02              mov.l   sp, r2
  FFF069C2  EF61              mov.l   r6, r1
  FFF069C4  754324            mov.l   #24h, r3 ; '$'
  FFF069C7  05860B01          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF069CB  717724            add     #24h, r7, r7 ; '$'
  FFF069CE  716624            add     #24h, r6, r6 ; '$'
  FFF069D1  755827            cmp     #27h, r8 ; '''
  FFF069D4  29CF              blt.b   loc_FFF069A3  ; XREF OUT: 0xFFF069A3:loc_FFF069A3
  FFF069D6  660B              mov.l   #0, r11
  FFF069D8  FBA278D3F7FF      mov.l   #unk_FFF7D378, r10  ; XREF OUT: 0xFFF7D378:unk_FFF7D378
loc_FFF069DE:
  ; XREF IN: 0xFFF06A32(Code_Near_Jump)
  FFF069DE  EFB1              mov.l   r11, r1
  FFF069E0  05703102          bsr.a   sub_FFF29B50  ; XREF OUT: 0xFFF29B50:sub_FFF29B50
  FFF069E4  6101              cmp     #0, r1
  FFF069E6  2046              beq.b   loc_FFF06A2C  ; XREF OUT: 0xFFF06A2C:loc_FFF06A2C
  FFF069E8  58A3              movu.b  [r10], r3
  FFF069EA  6011              sub     #1, r1
  FFF069EC  EDA601            mov.l   4[r10], r6
  FFF069EF  5B15              movu.b  r1, r5
  FFF069F1  75156C            mul     #6Ch, r5 ; 'l'
  FFF069F4  EF34              mov.l   r3, r4
  FFF069F6  4B56              add     r5, r6
  FFF069F8  75146C            mul     #6Ch, r4 ; 'l'
  FFF069FB  FF27C4            add     r12, r4, r7
  FFF069FE  FEC3D9            movu.b  [r3, r13], r9
  FFF06A01  6638              mov.l   #3, r8
loc_FFF06A03:
  ; XREF IN: 0xFFF06A2A(Code_Near_Jump)
  FFF06A03  EF62              mov.l   r6, r2
  FFF06A05  EF01              mov.l   sp, r1
  FFF06A07  754324            mov.l   #24h, r3 ; '$'
  FFF06A0A  7F8F              smovf
  FFF06A0C  EF91              mov.l   r9, r1
  FFF06A0E  05F53102          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF06A12  710E0A            add     #24h+var_1A, sp, r14
  FFF06A15  E3E1              mov.l   r1, [r14]
  FFF06A17  EF02              mov.l   sp, r2
  FFF06A19  EF71              mov.l   r7, r1
  FFF06A1B  754324            mov.l   #24h, r3 ; '$'
  FFF06A1E  052F0B01          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF06A22  716624            add     #24h, r6, r6 ; '$'
  FFF06A25  717724            add     #24h, r7, r7 ; '$'
  FFF06A28  6018              sub     #1, r8
  FFF06A2A  21D9              bne.b   loc_FFF06A03  ; XREF OUT: 0xFFF06A03:loc_FFF06A03
loc_FFF06A2C:
  ; XREF IN: 0xFFF069E6(Code_Near_Jump)
  FFF06A2C  621B              add     #1, r11
  FFF06A2E  628A              add     #8, r10
  FFF06A30  616B              cmp     #6, r11
  FFF06A32  29AC              blt.b   loc_FFF069DE  ; XREF OUT: 0xFFF069DE:loc_FFF069DE
  FFF06A34  FB1207BC0000      mov.l   #byte_BC07, r1  ; XREF OUT: 0x0000BC07:byte_BC07
  FFF06A3A  66D3              mov.l   #0Dh, r3
  FFF06A3C  6602              mov.l   #0, r2
  FFF06A3E  7F88              sstr.b
  FFF06A40  3F6D11            rtsd    #44h, r6-r13
