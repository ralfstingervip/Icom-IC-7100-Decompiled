; ============================================================================
; Function: sub_FFF46A00
; Address:  0xFFF46A00 - 0xFFF46A5E (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC55 (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF46A00:
  ; XREF IN: 0xFFF4DC55(Code_Near_Call)
  FFF46A00  FB12280C0000      mov.l   #byte_C28, r1  ; XREF OUT: 0x00000C28:byte_C28
  FFF46A06  6693              mov.l   #9, r3
  FFF46A08  754220            mov.l   #20h, r2 ; ' '
  FFF46A0B  7F88              sstr.b
  FFF46A0D  FB12310C0000      mov.l   #byte_C31, r1  ; XREF OUT: 0x00000C31:byte_C31
  FFF46A13  66A3              mov.l   #0Ah, r3
  FFF46A15  754220            mov.l   #20h, r2 ; ' '
  FFF46A18  7F88              sstr.b
  FFF46A1A  FB123B0C0000      mov.l   #byte_C3B, r1  ; XREF OUT: 0x00000C3B:byte_C3B
  FFF46A20  6643              mov.l   #4, r3
  FFF46A22  7542FF            mov.l   #-1, r2
  FFF46A25  7F88              sstr.b
  FFF46A27  FB42280C0000      mov.l   #byte_C28, r4  ; XREF OUT: 0x00000C28:byte_C28
  FFF46A2D  F94206FFFFFF7F    mov.l   #7FFFFFFFh, 18h[r4]
  FFF46A34  FB12440C0000      mov.l   #byte_C44, r1  ; XREF OUT: 0x00000C44:byte_C44
  FFF46A3A  66C3              mov.l   #0Ch, r3
  FFF46A3C  754220            mov.l   #20h, r2 ; ' '
  FFF46A3F  7F88              sstr.b
  FFF46A41  FB12500C0000      mov.l   #byte_C50, r1  ; XREF OUT: 0x00000C50:byte_C50
  FFF46A47  754314            mov.l   #14h, r3
  FFF46A4A  754220            mov.l   #20h, r2 ; ' '
  FFF46A4D  7F88              sstr.b
  FFF46A4F  FB12640C0000      mov.l   #byte_C64, r1  ; XREF OUT: 0x00000C64:byte_C64
  FFF46A55  754314            mov.l   #14h, r3
  FFF46A58  754220            mov.l   #20h, r2 ; ' '
  FFF46A5B  7F88              sstr.b
  FFF46A5D  02                rts
