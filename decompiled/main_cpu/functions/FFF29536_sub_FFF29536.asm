; ============================================================================
; Function: sub_FFF29536
; Address:  0xFFF29536 - 0xFFF29570 (size=58 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1C7C1 (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF29511 (sub_FFF29487) [Code_Near_Call]
;   <- 0xFFF295C9 (sub_FFF295C1) [Code_Near_Jump]
;   <- 0xFFF2C6D2 (sub_FFF2C6CC) [Code_Near_Call]
;   <- 0xFFF3FCF0 (sub_FFF0D4B4) [Code_Near_Call]
; ============================================================================

sub_FFF29536:
  ; XREF IN: 0xFFF1C7C1(Code_Near_Call), 0xFFF29511(Code_Near_Call), 0xFFF295C9(Code_Near_Jump), 0xFFF2C6D2(Code_Near_Call), 0xFFF3FCF0(Code_Near_Call)
  FFF29536  5B11              movu.b  r1, r1
  FFF29538  6101              cmp     #0, r1
  FFF2953A  2135              bne.b   loc_FFF2956F  ; XREF OUT: 0xFFF2956F:loc_FFF2956F
  FFF2953C  FB32C0C10000      mov.l   #byte_C1C0, r3  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF29542  FB42F0060000      mov.l   #byte_6F0, r4  ; XREF OUT: 0x000006F0:byte_6F0
  FFF29548  6602              mov.l   #0, r2
loc_FFF2954A:
  ; XREF IN: 0xFFF2955E(Code_Near_Jump)
  FFF2954A  5845              movu.b  [r4], r5
  FFF2954C  7555FF            cmp     #-1, r5
  FFF2954F  2011              beq.b   loc_FFF29560  ; XREF OUT: 0xFFF29560:loc_FFF29560
  FFF29551  FD2A45            mov.l   [r4+], r5
  FFF29554  6212              add     #1, r2
  FFF29556  5B22              movu.b  r2, r2
  FFF29558  FD2235            mov.l   r5, [r3+]
  FFF2955B  75523C            cmp     #3Ch, r2 ; '<'
  FFF2955E  29EC              blt.b   loc_FFF2954A  ; XREF OUT: 0xFFF2954A:loc_FFF2954A
loc_FFF29560:
  ; XREF IN: 0xFFF2954F(Code_Near_Jump)
  FFF29560  6604              mov.l   #0, r4
  FFF29562  08                bra.s   loc_FFF2956A  ; XREF OUT: 0xFFF2956A:loc_FFF2956A
loc_FFF29563:
  ; XREF IN: 0xFFF2956D(Code_Near_Jump)
  FFF29563  6212              add     #1, r2
  FFF29565  5B22              movu.b  r2, r2
  FFF29567  FD2234            mov.l   r4, [r3+]
loc_FFF2956A:
  ; XREF IN: 0xFFF29562(Code_Near_Jump)
  FFF2956A  75523C            cmp     #3Ch, r2 ; '<'
  FFF2956D  29F6              blt.b   loc_FFF29563  ; XREF OUT: 0xFFF29563:loc_FFF29563
loc_FFF2956F:
  ; XREF IN: 0xFFF2953A(Code_Near_Jump)
  FFF2956F  02                rts
