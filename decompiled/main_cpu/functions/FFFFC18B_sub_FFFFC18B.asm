; ============================================================================
; Function: sub_FFFFC18B
; Address:  0xFFFFC18B - 0xFFFFC1AF (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFFFC766 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC7FE (sub_FFFFC7EC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Jump]
; ============================================================================

sub_FFFFC18B:
  ; XREF IN: 0xFFFFC766(Code_Near_Call), 0xFFFFC7FE(Code_Near_Call)
  FFFFC18B  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFFFC190  FB4E06C008        mov.l   #byte_8C006, r4  ; XREF OUT: 0x0008C006:byte_8C006
  FFFFC195  F55140            btst    #1, 40h[r5].b
  FFFFC198  200F              beq.b   loc_FFFFC1A7  ; XREF OUT: 0xFFFFC1A7:loc_FFFFC1A7
  FFFFC19A  F54220            btst    #2, 20h[r4].b
  FFFFC19D  2111              bne.b   loc_FFFFC1AE  ; XREF OUT: 0xFFFFC1AE:loc_FFFFC1AE
  FFFFC19F  754132            mov.l   #32h, r1 ; '2'
  FFFFC1A2  F14220            bset    #2, 20h[r4].b
  FFFFC1A5  2E8F              bra.b   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
loc_FFFFC1A7:
  ; XREF IN: 0xFFFFC198(Code_Near_Jump)
  FFFFC1A7  F54220            btst    #2, 20h[r4].b
  FFFFC1AA  14                beq.s   loc_FFFFC1AE  ; XREF OUT: 0xFFFFC1AE:loc_FFFFC1AE
  FFFFC1AB  F14A20            bclr    #2, 20h[r4].b
loc_FFFFC1AE:
  ; XREF IN: 0xFFFFC19D(Code_Near_Jump), 0xFFFFC1AA(Code_Near_Jump)
  FFFFC1AE  02                rts
