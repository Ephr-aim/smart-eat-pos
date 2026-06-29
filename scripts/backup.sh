#!/bin/bash
BACKUP_DIR="/home/ephraim/smart-eat-pos/backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/bulanda_backup_${DATE}.json"

mkdir -p "$BACKUP_DIR"

PGPASSWORD="postgres123" pg_dump -h localhost -U postgres -d bulanda_canteen --data-only --inserts > "$BACKUP_DIR/bulanda_db_${DATE}.sql" 2>/dev/null

psql -U postgres -d bulanda_canteen -t -A -c "SELECT json_build_object(
    'backup_date', now(),
    'orders', (SELECT json_agg(row_to_json(orders)) FROM orders),
    'menu_items', (SELECT json_agg(row_to_json(menu_items)) FROM menu_items),
    'users', (SELECT json_agg(row_to_json(users)) FROM users),
    'discounts', (SELECT json_agg(row_to_json(discounts)) FROM discounts)
);" > "$BACKUP_FILE" 2>/dev/null

echo "Backup created: $BACKUP_FILE"

# Delete backups older than 72 hours
find "$BACKUP_DIR" -name "bulanda_backup_*.json" -type f -mmin +4320 -delete
find "$BACKUP_DIR" -name "bulanda_db_*.sql" -type f -mmin +4320 -delete
echo "Cleaned up backups older than 72 hours"
