class Tables {
  static const createUsers = '''
  CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    role TEXT CHECK(role IN ('ADMIN','FOUNDER','MANAGER','PRESIDENT'))
  );
  ''';

  static const createAcademicYears = '''
  CREATE TABLE academic_years (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    is_active INTEGER DEFAULT 0
  );
  ''';

  static const createBlocks = '''
  CREATE TABLE blocks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
  );
  ''';

  static const createRooms = '''
  CREATE TABLE rooms (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    number TEXT NOT NULL,
    block_id INTEGER NOT NULL,
    type TEXT,
    status TEXT CHECK(status IN ('FREE','OCCUPIED','MAINTENANCE','DAMAGED','RENOVATED')) DEFAULT 'FREE',
    FOREIGN KEY(block_id) REFERENCES blocks(id)
  );
  ''';

  static const createStudents = '''
  CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    level TEXT CHECK(level IN ('L1','L2','L3')) NOT NULL,
    email TEXT,
    phone TEXT
  );
  ''';

  static const createRoomOccupations = '''
  CREATE TABLE room_occupations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    room_id INTEGER,
    student_id INTEGER,
    academic_year_id INTEGER,
    FOREIGN KEY(room_id) REFERENCES rooms(id),
    FOREIGN KEY(student_id) REFERENCES students(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id)
  );
  ''';

  static const createRoomPrices = '''
  CREATE TABLE room_prices (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    room_id INTEGER,
    academic_year_id INTEGER,
    price INTEGER,
    FOREIGN KEY(room_id) REFERENCES rooms(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id),
    UNIQUE(room_id, academic_year_id)
  );
  ''';

  static const createRoomConditions = '''
  CREATE TABLE room_conditions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    room_id INTEGER,
    academic_year_id INTEGER,
    condition TEXT CHECK(condition IN ('GOOD','NEEDS_REPAIR','DAMAGED','RENOVATED')),
    notes TEXT,
    last_check TEXT,
    FOREIGN KEY(room_id) REFERENCES rooms(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id),
    UNIQUE(room_id, academic_year_id)
  );
  ''';

  static const createMaintenanceTasks = '''
  CREATE TABLE maintenance_tasks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    room_id INTEGER,
    academic_year_id INTEGER,
    description TEXT,
    priority TEXT CHECK(priority IN ('LOW','MEDIUM','HIGH')),
    status TEXT CHECK(status IN ('PENDING','IN_PROGRESS','DONE')),
    estimated_cost INTEGER,
    FOREIGN KEY(room_id) REFERENCES rooms(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id)
  );
  ''';

  static const createCityPresidents = '''
  CREATE TABLE city_presidents (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER NOT NULL,
    academic_year_id INTEGER NOT NULL,
    start_date TEXT,
    end_date TEXT,
    FOREIGN KEY(student_id) REFERENCES students(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id),
    UNIQUE(academic_year_id)
  );
  ''';

  static const createCityRules = '''
  CREATE TABLE city_rules (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    academic_year_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    penalty TEXT,
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id)
  );
  ''';

  static const createRuleViolations = '''
  CREATE TABLE rule_violations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    rule_id INTEGER,
    academic_year_id INTEGER,
    date TEXT,
    note TEXT,
    FOREIGN KEY(student_id) REFERENCES students(id),
    FOREIGN KEY(rule_id) REFERENCES city_rules(id),
    FOREIGN KEY(academic_year_id) REFERENCES academic_years(id)
  );
  ''';
}
