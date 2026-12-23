; ============================================================================
; Function: sub_FFF71245
; Address:  0xFFF71245 - 0xFFF712B7 (size=114 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF717D2 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF7183C (sub_FFF71742) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF704D3 (sub_FFF704D3) [Code_Near_Call]
;   -> 0xFFF706AD (sub_FFF706AD) [Code_Near_Call]
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70822 (sub_FFF70822) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71245:
  ; XREF IN: 0xFFF717D2(Code_Near_Call), 0xFFF7183C(Code_Near_Call)
  FFF71245  6E69              pushm   r6-r9
  FFF71247  EF17              mov.l   r1, r7
  FFF71249  6611              mov.l   #1, r1
  FFF7124B  EF29              mov.l   r2, r9
  FFF7124D  0586F2FF          bsr.a   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF71251  5B75              movu.b  r7, r5
  FFF71253  FB62C02B0000      mov.l   #byte_2BC0, r6  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF71259  751514            mul     #14h, r5
  FFF7125C  4B56              add     r5, r6
  FFF7125E  6246              add     #4, r6
  FFF71260  754850            mov.l   #50h, r8 ; 'P'
loc_FFF71263:
  ; XREF IN: 0xFFF7127E(Code_Near_Jump)
  FFF71263  EC61              mov.l   [r6], r1
  FFF71265  7542FE            mov.l   #-2, r2
  FFF71268  0545F4FF          bsr.a   sub_FFF706AD  ; XREF OUT: 0xFFF706AD:sub_FFF706AD
  FFF7126C  6101              cmp     #0, r1
  FFF7126E  2812              bge.b   loc_FFF71280  ; XREF OUT: 0xFFF71280:loc_FFF71280
  FFF71270  6018              sub     #1, r8
  FFF71272  FB1A340C          mov.l   #0C34h, r1
  FFF71276  5F88              movu.w  r8, r8
  FFF71278  05FAF0FF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF7127C  6108              cmp     #0, r8
  FFF7127E  2AE5              bgt.b   loc_FFF71263  ; XREF OUT: 0xFFF71263:loc_FFF71263
loc_FFF71280:
  ; XREF IN: 0xFFF7126E(Code_Near_Jump)
  FFF71280  6108              cmp     #0, r8
  FFF71282  2025              beq.b   loc_FFF712A7  ; XREF OUT: 0xFFF712A7:loc_FFF712A7
  FFF71284  FB1A0002          mov.l   #200h, r1
  FFF71288  EF92              mov.l   r9, r2
  FFF7128A  0598F5FF          bsr.a   sub_FFF70822  ; XREF OUT: 0xFFF70822:sub_FFF70822
  FFF7128E  711600            add     #0, r1, r6
  FFF71291  2811              bge.b   loc_FFF712A2  ; XREF OUT: 0xFFF712A2:loc_FFF712A2
  FFF71293  FB12008F42C0      mov.l   #-3FBD7100h, r1
  FFF71299  05ACEFFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7129D  EF61              mov.l   r6, r1
  FFF7129F  3F6904            rtsd    #10h, r6-r9
loc_FFF712A2:
  ; XREF IN: 0xFFF71291(Code_Near_Jump)
  FFF712A2  6601              mov.l   #0, r1
  FFF712A4  3F6904            rtsd    #10h, r6-r9
loc_FFF712A7:
  ; XREF IN: 0xFFF71282(Code_Near_Jump)
  FFF712A7  FB12008742C0      mov.l   #-3FBD7900h, r1
  FFF712AD  0598EFFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF712B1  FB16FE            mov.l   #-2, r1
  FFF712B4  3F6904            rtsd    #10h, r6-r9
