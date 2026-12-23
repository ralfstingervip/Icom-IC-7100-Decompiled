; ============================================================================
; Function: sub_2A6B1
; Address:  0x0002A6B1 - 0x0002A734 (size=131 bytes, chunks=1)
; Callers (3):
;   <- 0x00025E9B (sub_25E54) [Code_Near_Call]
;   <- 0x00026167 (sub_2613C) [Code_Near_Call]
;   <- 0x00026E6C (sub_26E50) [Code_Near_Call]
; ============================================================================

sub_2A6B1:
  ; XREF IN: 0x00025E9B(Code_Near_Call), 0x00026167(Code_Near_Call), 0x00026E6C(Code_Near_Call)
  0002A6B1  760080B8          mov     #80h, AR3
  0002A6B5  12B440            cmp     AR3 < T0, TC1
  0002A6B8  04644E            bcc     loc_2A709, TC1  ; XREF OUT: 0x0002A709:loc_2A709
  0002A6BB  760040B8          mov     #40h, AR3
  0002A6BF  12B440            cmp     AR3 < T0, TC1
  0002A6C2  046440            bcc     loc_2A705, TC1  ; XREF OUT: 0x0002A705:loc_2A705
  0002A6C5  760020B8          mov     #20h, AR3
  0002A6C9  12B440            cmp     AR3 < T0, TC1
  0002A6CC  046432            bcc     loc_2A701, TC1  ; XREF OUT: 0x0002A701:loc_2A701
  0002A6CF  760010B8          mov     #10h, AR3
  0002A6D3  12B440            cmp     AR3 < T0, TC1
  0002A6D6  046424            bcc     loc_2A6FD, TC1  ; XREF OUT: 0x0002A6FD:loc_2A6FD
  0002A6D9  3C8B              mov     #8, AR3
  0002A6DB  12B440            cmp     AR3 < T0, TC1
  0002A6DE  046418            bcc     loc_2A6F9, TC1  ; XREF OUT: 0x0002A6F9:loc_2A6F9
  0002A6E1  3C4B              mov     #4, AR3
  0002A6E3  12B440            cmp     AR3 < T0, TC1
  0002A6E6  66E4              bcc     loc_2A6F5, TC1  ; XREF OUT: 0x0002A6F5:loc_2A6F5
  0002A6E8  3C2B              mov     #2, AR3
  0002A6EA  12B440            cmp     AR3 < T0, TC1
  0002A6ED  3C1B              mov     #1, AR3
  0002A6EF  3C2B              mov     #2, AR3
  0002A6F1  9EE4              xccpart TC1
  0002A6F3  4A16              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
loc_2A6F5:
  ; XREF IN: 0x0002A6E6(Code_Near_Jump)
  0002A6F5  4A12              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
  0002A6F7  3D3B              || mov #3, AR3
loc_2A6F9:
  ; XREF IN: 0x0002A6DE(Code_Near_Jump)
  0002A6F9  4A0E              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
  0002A6FB  3D4B              || mov #4, AR3
loc_2A6FD:
  ; XREF IN: 0x0002A6D6(Code_Near_Jump)
  0002A6FD  4A0A              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
  0002A6FF  3D5B              || mov #5, AR3
loc_2A701:
  ; XREF IN: 0x0002A6CC(Code_Near_Jump)
  0002A701  4A06              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
  0002A703  3D6B              || mov #6, AR3
loc_2A705:
  ; XREF IN: 0x0002A6C2(Code_Near_Jump)
  0002A705  4A02              b       loc_2A70B  ; XREF OUT: 0x0002A70B:loc_2A70B
  0002A707  3D7B              || mov #7, AR3
loc_2A709:
  ; XREF IN: 0x0002A6B8(Code_Near_Jump)
  0002A709  3C8B              mov     #8, AR3
loc_2A70B:
  ; XREF IN: 0x0002A6F3(Code_Near_Jump), 0x0002A6F5(Code_Near_Jump), 0x0002A6F9(Code_Near_Jump), 0x0002A6FD(Code_Near_Jump), 0x0002A701(Code_Near_Jump), 0x0002A705(Code_Near_Jump)
  0002A70B  3C00              mov     #0, AC0
  0002A70D  043416            bcc     loc_2A726, T0 <= #0  ; XREF OUT: 0x0002A726:loc_2A726
  0002A710  7C000154          sub     #1, T0, T1
  0002A714  525E              mov     T1, BRC0
  0002A716  7C0001CB          sub     #1, AR3, AR4
  0002A71A  4A86              rptblocal loc_2A724  ; XREF OUT: 0x0002A724:loc_2A724
  0002A71C  35C5              || neg AR4, T1
  0002A71E  86449100          mpym    *AR2+, *AR1+, AC1
  0002A722  5C55              sfts    AC1, T1
loc_2A724:
  ; XREF IN: 0x0002A71A(Data_Informational)
  0002A724  2410              add     AC1, AC0
loc_2A726:
  ; XREF IN: 0x0002A70D(Code_Near_Jump)
  0002A726  104500            sfts    AC0, #0, AC1
  0002A729  101810            exp     AC1, T1
  0002A72C  265B              sub     T1, AR3
  0002A72E  CB01              mov     AR3, *AR0
  0002A730  5C05              sfts    AC0, T1
  0002A732  4804              ret
